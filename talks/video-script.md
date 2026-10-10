# KubeCon speaker video script

Short sentences on purpose — easier to say, ~3 minutes at a calm pace.

**[Who I am]**

Hello, my name is Filip Srsen. I am in my final year of master's studies at the
Department of Applied Informatics, Comenius University in Bratislava. I also work as
a Platform Engineer at Dell Technologies, where I use Docker, Kubernetes and CI/CD
tools every day.

**[The problem]**

For my master's thesis, I rebuilt our department's small research cluster. We have a
few GPU machines for students and researchers. The machines were standalone, so data
and environments had to be copied between them by hand. There was no monitoring, so
nobody knew which machine was free. And GPU time was reserved by posting messages
into a Microsoft Teams channel.

**[What I built]**

The goal was simple: one platform, managed by one person. We now run a single K3s
cluster on the machines we already had. Volcano handles batch scheduling with queues
and fair share. HAMi slices our consumer GPUs into fractional GPUs, so several people
can share one card. On top of that, we run JupyterHub, MLflow, Kube-Ray and Harbor,
all behind single sign-on with Keycloak.

**[The result]**

The best part: the platform is still managed by one person, with only a few hours of
admin work per week. And it stays flexible. We recently added two new nodes, each
with an RTX 5090. They joined the cluster, and researchers could use them the same
day. No rebuild, no new tools — the platform just got bigger.

**[The talk]**

In my talk, I will show this platform as an honest case study: the architecture, what
broke, and how to keep a cluster like this easy to run, but open to grow. The CFP
link is in the description. Thank you for watching.
