"""Browser regression of the independent responsive adapter, not firmware."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import argparse

ROOT = Path(__file__).parent
parser = argparse.ArgumentParser()
parser.add_argument("--browser", choices=("chromium", "webkit"), default="chromium")
args = parser.parse_args()
html = (ROOT / "fixture.html").read_text(encoding="utf-8")
css = (ROOT / "ik-mobile.css").read_text(encoding="utf-8")
link = '<link rel="stylesheet" href="ik-mobile.css">'
assert html.count(link) == 1
html = html.replace(link, "<style>" + css + "</style>")
sizes = [(320,568),(375,667),(390,844),(430,932),(767,1024),
         (768,1024),(844,390),(1280,800)]

with sync_playwright() as p:
    browser = getattr(p, args.browser).launch(headless=True)
    for width,height in sizes:
        mobile = width <= 767 or (width,height) == (844,390)
        page = browser.new_page(viewport={"width":width,"height":height},
                                has_touch=mobile, is_mobile=mobile)
        errors = []
        page.on("pageerror", lambda e: errors.append(str(e)))
        page.set_content(html)
        visible = page.locator("#menu button:visible")
        assert visible.count() == 10
        assert not page.get_by_text("无权限入口",exact=True).is_visible()
        assert not page.get_by_text("被原生权限样式隐藏的入口",exact=True).is_visible()
        if mobile:
            assert page.evaluate("document.documentElement.scrollWidth <= innerWidth")
            for button in visible.all():
                box = button.bounding_box()
                assert box["height"] >= 44, (width, button.inner_text(), box)
                assert box["x"] >= 0 and box["x"] + box["width"] <= width + 1
                assert button.evaluate("x=>getComputedStyle(x).fontSize") == "16px"
            assert page.locator("#menu").evaluate('x=>getComputedStyle(x).gridTemplateColumns.split(" ").length') == 2
            # A long additional authorized entry must wrap, not be truncated or hidden.
            page.evaluate("""() => render('新增加的非常长的网络配置功能名称及线路状态查看入口')""")
            assert visible.count() == 11
            assert page.evaluate("document.documentElement.scrollWidth <= innerWidth")
            assert visible.last.bounding_box()["height"] >= 44
            assert visible.last.evaluate("x=>x.scrollWidth <= x.clientWidth")
        else:
            assert visible.first.evaluate("x=>getComputedStyle(x).fontSize") == "12px"
            assert page.locator("#menu").evaluate("x=>getComputedStyle(x).display") == "flex"
        wg = page.get_by_role("button", name="WireGuard 设备配置及导出", exact=True)
        wg.click()
        assert page.locator("#title").inner_text() == "WireGuard 设备配置及导出"
        page.locator("#open").click()
        dialog = page.locator("#dialog")
        assert dialog.is_visible() and dialog.bounding_box()["width"] <= width
        if mobile:
            assert dialog.locator("input").evaluate("x=>getComputedStyle(x).fontSize") == "16px"
            dialog.locator("input").fill("example.test")
            assert dialog.locator("input").input_value() == "example.test"
        dialog.get_by_text("关闭", exact=True).click()
        assert not dialog.is_visible()
        # Reflow the same DOM on rotation / window resize without losing navigation.
        page.set_viewport_size({"width":390 if width > 767 else 844,
                                "height":844 if width > 767 else 390})
        assert page.locator("#title").inner_text() == "WireGuard 设备配置及导出"
        assert visible.count() == (11 if mobile else 10)
        assert not page.get_by_text("无权限入口",exact=True).is_visible()
        assert not errors, errors
        print(f"{args.browser} {width}x{height}: PASS", flush=True)
        page.close()
    browser.close()
