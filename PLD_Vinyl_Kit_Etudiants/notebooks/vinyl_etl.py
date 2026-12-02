# ---
# jupyter:
#   jupytext:
#     cell_metadata_filter: -all
#     formats: ipynb,py:percent
#     text_representation:
#       extension: .py
#       format_name: percent
#       format_version: '1.3'
#       jupytext_version: 1.19.6
# ---

# %% [markdown]
# # Vinyl – Data Cleaning & ETL

# %% [markdown]
# ## 1. Audit initial

# %%
import pandas as pd

df = pd.read_csv("../data/vinyl_shop_corrupted.csv")

df.head(5)
