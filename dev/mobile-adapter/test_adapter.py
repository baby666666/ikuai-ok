from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
ROOT = Path(__file__).parent
with sync_playwright() as p:
    executable = shutil.which('chromium') or shutil.which('chromium-browser')
    browser = p.chromium.launch(headless=True, executable_path=executable)
    for width in (320, 375, 390, 430, 767, 768, 1280):
        page = browser.new_page(viewport={'width':width,'height':844})
        errors=[]
        page.on('pageerror',lambda e: errors.append(str(e)))
        page.set_content((ROOT/'fixture.html').read_text().replace('<link rel="stylesheet" href="ik-mobile.css">','<style>'+ (ROOT/'ik-mobile.css').read_text()+'</style>'))
        visible = page.locator('#menu button:visible')
        assert visible.count()==10, (width,visible.count())
        assert not page.get_by_text('无权限入口',exact=True).is_visible()
        assert not page.get_by_text('被原生权限样式隐藏的入口',exact=True).is_visible()
        if width <= 767:
            assert page.evaluate('document.documentElement.scrollWidth <= innerWidth'),width
            for b in visible.all():
                assert b.bounding_box()['height'] >= 44,(width,b.inner_text(),b.bounding_box())
                assert b.evaluate('x=>getComputedStyle(x).fontSize')=='16px'
            assert page.locator('#menu').evaluate('x=>getComputedStyle(x).gridTemplateColumns.split(" ").length')==2
        else:
            assert visible.first.evaluate('x=>getComputedStyle(x).fontSize')=='12px'
            assert page.locator('#menu').evaluate('x=>getComputedStyle(x).display')=='flex'
        visible.last.click()
        assert page.locator('#title').inner_text()=='WireGuard 设备配置及导出'
        page.locator('#open').click()
        d=page.locator('#dialog')
        assert d.is_visible() and d.bounding_box()['width']<=width
        if width <= 767:
            assert d.locator('input').evaluate('x=>getComputedStyle(x).fontSize')=='16px'
        d.get_by_text('关闭',exact=True).click()
        assert not d.is_visible()
        assert not errors,errors
        print(f'{width}px: PASS')
        page.close()
    browser.close()
