# Kubecon video script

Hello, my name is Filip Srsen. I am curently at my last year of studies master as Department of Applied Informatics at Comenius University in Bratislava. 
I've also been workin as a Platform/Ops Engineer at Dell Technologies for a couple of years now. 
As a part of my master's thesis I am taking on a small research cluster built on opensource tools and consumer hardware that can be feasibly managed by just one person admin team.
Our department had multiple GPU machines for students/researches to use. However the management was flawed from the beginning. Machines were standalone so data and environemts needed to be migrated manualy between them.
No monitoring was in place so that you did not really know which machine is free. MS Teams group was used for reserving slots for long running trainings. 
We wanted to build a platform that would take of most of these issues and still be possible to manage just by a single person. 
We have build a multi node k3s cluster with HaMI and Volcano to do GPU slicing and scheduling. Added Jupyterhub, MLFlow and Kuberay so that doing reasearch is easy. Secured everything with Keycloak
