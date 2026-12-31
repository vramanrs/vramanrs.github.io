# Raman Rayaprolu

Academic homepage for [vramanrs.github.io](https://vramanrs.github.io/). The site is static and has no build step. The layout is inspired by the [al-folio](https://github.com/alshedivat/al-folio) Jekyll theme.

## Local preview

Double-click `index.html` in Finder to view the page without a server.

To use [the local preview](http://127.0.0.1:4180/), double-click `preview.command` on macOS or run the following command from the repository directory with Python 3.

```sh
python3 preview.command
```

Keep the Terminal window open while using the preview. Press Control-C to stop it. If you restart your Mac, run the launcher again. If port 4180 is busy, the launcher opens `index.html` directly. The preview only serves the homepage, stylesheet, portrait, and public assets.

## Updates

- Edit the biography and contact links in `index.html`. For a new announcement, copy the first `<li>` in `.news-list` and update both the visible date and the `datetime` attribute.
- Replace `assets/Raman_Rayaprolu_CV.pdf` with the public version of the CV. Keep private originals in the ignored `cv/` folder.
- Adjust the layout and colors in `style.css`. The light/dark switch in `assets/theme.js` uses the system preference until a visitor selects a theme.
- Roboto is hosted locally under the [SIL Open Font License](assets/fonts/Roboto-LICENSE.txt). The Google Scholar icon is from [Simple Icons](https://github.com/simple-icons/simple-icons/blob/develop/icons/googlescholar.svg). The remaining icons are from [Bootstrap Icons](https://icons.getbootstrap.com/) under the [MIT license](assets/Bootstrap-Icons-LICENSE.txt).

## GitHub Pages

The [repository](https://github.com/vramanrs/vramanrs.github.io) publishes from the root of `main`. Committing to a local branch leaves the public site unchanged. To deploy a reviewed version, merge it into `main` and push to GitHub.

For the default GitHub address, omit the root `CNAME` file and confirm that **Custom domain** is empty in [Settings → Pages](https://github.com/vramanrs/vramanrs.github.io/settings/pages). Check the [deployment](https://github.com/vramanrs/vramanrs.github.io/actions) and verify the site over HTTPS.
