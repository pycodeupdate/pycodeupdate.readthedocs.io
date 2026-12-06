"""Sphinx configuration for the PyCodeUpdate documentation."""

from datetime import datetime

from packaging.version import Version
from pycodeupdate.__version__ import __version__

# Project metadata and package version.
project: str = "PyCodeUpdate"
author: str = "PyCodeUpdate Team and Contributors"
description: str = (
    "A Python package that empowers developers to deliver remote updates to "
    "deployed client applications with automated version checking and seamless "
    "update management."
)
release: str = __version__
parsed_version: Version = Version(release)
version: str = f"{parsed_version.major}.{parsed_version.minor}"
copyright: str = f"{datetime.now().year} {author}"  # noqa: A001

# Sphinx core: source formats, defaults, and build inputs.
needs_sphinx: str = "9.2"
root_doc: str = "index"
language: str = "en"
today_fmt: str = "%B %d, %Y"
source_suffix: dict[str, str] = {
    ".rst": "restructuredtext",
    ".md": "markdown",
}
primary_domain: str = "py"
highlight_language: str = "python3"
exclude_patterns: list[str] = [
    "_build",
    ".venv",
    ".venv/**",
    "venv",
    "venv/**",
    ".git",
    ".git/**",
    "__pycache__",
    "**/__pycache__",
    "pycodeupdate",
    "pycodeupdate/**",
    "Thumbs.db",
    ".DS_Store",
    "README.md",
    "**/README.md",
    "CODE_OF_CONDUCT.md",
    "CONTRIBUTING.md",
    "SECURITY.md",
    "CHANGELOG.md",
    ".github",
    ".github/**",
]
templates_path: list[str] = []

# Extensions and configuration for their respective tooling.
extensions: list[str] = [
    "myst_parser",
    "sphinx_design",
    "sphinx_sitemap",
    "sphinx_copybutton",
    "sphinxext.opengraph",
    "sphinx.ext.autodoc",
    "sphinx.ext.autosummary",
    "sphinx.ext.viewcode",
    "sphinx.ext.extlinks",
    "sphinx.ext.intersphinx",
]

# MyST Markdown parsing.
myst_enable_extensions: list[str] = [
    "colon_fence",
    "deflist",
    "fieldlist",
    "substitution",
    "tasklist",
]
myst_heading_anchors: int = 3

# API documentation generation and formatting.
autosummary_generate: bool = True
autosummary_imported_members: bool = False
autodoc_member_order: str = "bysource"
autodoc_typehints: str = "description"
autodoc_typehints_format: str = "short"
autoclass_content: str = "both"
autodoc_inherit_docstrings: bool = True

# Link Python standard-library references using Sphinx's remote inventory.
intersphinx_mapping: dict[str, tuple[str, None]] = {
    "python": ("https://docs.python.org/3", None),
}

# Code copying and syntax highlighting.
copybutton_prompt_text: str = r">>> |\.\.\. |\$ |In \[\d*\]: "
copybutton_prompt_is_regexp: bool = True
copybutton_only_copy_prompt_lines: bool = False
pygments_style: str = "colorful"
pygments_dark_style: str = "one-dark"

# Build warnings and doctest behavior.
nitpicky: bool = True
keep_warnings: bool = True
show_warning_types: bool = True
todo_include_todos: bool = False
trim_doctest_flags: bool = True

# HTML output, canonical URL, and page metadata.
html_theme: str = "furo"
html_title: str = "PyCodeUpdate"
html_short_title: str = "PyCodeUpdate"
html_last_updated_fmt: str = "%b %d, %Y"
html_show_sphinx: bool = False
html_show_copyright: bool = True
html_copy_source: bool = False
html_domain_indices: bool = True
html_use_index: bool = True
html_baseurl: str = "https://pycodeupdate.readthedocs.io/"
html_meta: dict[str, str] = {"description": description}
# html_favicon: str = "_static/favicon.ico"
# html_static_path: list[str] = ["_static"]

# Furo colors, navigation, source links, and sidebar components.
html_theme_options: dict[str, object] = {
    "light_css_variables": {
        "color-brand-primary": "#0891B2",
        "color-brand-content": "#0891B2",
    },
    "dark_css_variables": {
        "color-brand-primary": "#22D3EE",
        "color-brand-content": "#22D3EE",
    },
    "sidebar_hide_name": False,
    "navigation_with_keys": True,
    "source_repository": "https://github.com/pycodeupdate/pycodeupdate.readthedocs.io/",
    "source_branch": "main",
    "source_directory": "/",
}
html_sidebars: dict[str, list[str]] = {
    "**": [
        "sidebar/brand.html",
        "sidebar/search.html",
        "sidebar/scroll-start.html",
        "sidebar/navigation.html",
        "sidebar/scroll-end.html",
        "sidebar/variant-selector.html",
    ],
}

# Sitemap and Open Graph social metadata.
sitemap_url_scheme: str = "{link}"
ogp_site_url: str = html_baseurl
ogp_site_name: str = "PyCodeUpdate"
# ogp_image = "https://pycodeupdate.readthedocs.io/_static/social-preview.png"
ogp_description: str = description
ogp_type: str = "website"
