# Workroom IM ORCA

An independent WorkLoom IM checkout configured for Stably Orca. The standard startup applies database migrations and opens the sign-in flow. Provision the first owner with `pnpm orca:owner`, then sign in with the workspace slug, email, and password.

Use `pnpm preview:all` for the three browser clients or `pnpm app` for the source desktop client. The public service frontend requires a configured workspace and a trusted channel identity.

`pnpm orca:verify` runs the four independent local verification checks and prints a receipt for the exact Git commit.

[Setup and usage](README.md) · [Design and acceptance](docs/ORCA-IM.md)
