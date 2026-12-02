{ pkgs, ... }:

{
  # Python 3.10–3.13 recommended by the subject
  languages.python = {
    enable = true;
    package = pkgs.python313;
    venv = {
      enable = true; # creates and activates .venv automatically
      requirements = ./requirements.txt;
    };
  };

  packages = with pkgs;[
    python313Packages.jupytext
    watchexec
  ];

  # `devenv up`: on each save of the .py, refresh and execute the paired .ipynb
  scripts.nb-refresh.exec = ''
    set -e
    jupytext --to ipynb --update notebooks/01_data_cleaning.py \
      --output notebooks/01_data_cleaning.ipynb
    jupyter nbconvert --to notebook --execute --allow-errors \
      --inplace notebooks/01_data_cleaning.ipynb
  '';

  processes.notebook-watch.exec = ''
    watchexec --watch notebooks --exts py --debounce 500ms --postpone -- nb-refresh
  '';

  # `devenv up`: start JupyterLab on the notebook (opens the browser)
  processes.jupyter-lab.exec = ''
    jupyter-lab notebooks/01_data_cleaning.ipynb
  '';

  # Register the .venv kernel so Jupyter / VS Code can select it
  enterShell = ''
    python -m ipykernel install --user --name operation-glitch \
      --display-name "Python (.venv operation-glitch)" >/dev/null 2>&1 || true
    echo "Operation Glitch env ready: $(python --version)"
  '';
}
