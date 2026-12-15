# Final project report (D6)
Final report + user guide together: 3%.
Due: Thursday, December 10, 2026 (Week 16).
Submit the final project report and user guide together as directed on LEA.
Final demonstrations remain December 2, 3 and 4; peer evaluations remain December 9.
The exact submission time is specified through LEA.

## Executive summary / problem and users
This is an API designed for applications that want to quickly implement a chat system to their software, to avoid needing to create one themselves. This API allows applications to create accounts for each user, host text messages between a specific number of users, assign administrative roles in the various groups and apply restrictive measures for problematic or underaged users.

## Final scope and requirement traceability
We initially wanted the core GET, POST, PUT and DELETE requests working for each user account, groupings of accounts with the option to include channels in the groups, and messages with the option to include attachments in the messages, while also ensuring underaged accounts can not access adult content and restrict accounts with suspicious activity. As we developed the API, we realized the scop needed to be altered to fit with the requirements of the class as well as fit with the time constraints, so we dropped attachments and included a censorship system. We wanted to have everything done within 3 deliverables.

### Deliverable 1
We wanted to get the overall file structure, database implementation, basic GET request functionality for user accounts and a simple front-end display, but we did not have the time to implement the GET request from the database data.

### Deliverable 2
We aimed to finish all that was missing from the previous deliverable and include all the other GET request functionality for the other database fields, as well as POST, PUT and DELETE for all fields, while still updating the front-end to display the new information. We were only able to implement the missing deliverable 1 functions, all the GET, POST, PUT and DELETE requests for the user accounts, groups and channels, but there were no connection between groups and channels actions. We also included properly formatted error messages for some interactions. The front-end was edited to display the new information, but it was causing errors, instead of properly displaying anything useful. We updated our documentation to reflect the new level of progress the API was at.

### Deliverable 3
This was the deliverable where we had to finish everything that was missing from the scope, class requirements and the previous deliverable. We were able to finish all the GET, POST, PUT, DELETE for every field, as well as enforce authorization/authentication on all requests that require it. We included the missing error messages and message censorship. We did not update the front-end to focus on implementing everything else, but we did update our documentation for the last time.

## Architecture and design decisions
We decided to structure most of the data to not store any backups, to prevent overloading the database. We tried to kee the API lightweight, by actually deleting accounts, instead of simply deactivating them. We also wanted to keep the API simple, so the one who creates a chatroom is the only one who has administrative powers over what happens inside, wether it is to delete a message, create a new channel or to kick out a user from the chat. Only a registered account with no suspicion can create a new chatroom to prevent them from dragging innocent accounts into a sort of dangerous chatroom. We also decided that any account with suspicion will have their account publicly marked, so anyone can tell that the account has questionable activity, while allowing the user of the account in question to know why they are missing certain functionality with our API.

## Resources, HTTP contract and relational model

Our API contracts define what each endpoint provides and the parameters required to get a given result, except where private information is involved, in which case the API returns generic responses to prevent data exposure.

Our chat service can be summarized as groups of users sending messages and divided by the purposes of a channel. This summary leads naturally to the following resources: `groups`, `users`, `messages`, `channels`. The database contains all of those resources as entities with the addition of fields necessary for admin management. On top of that, we have connective tables linking users to groups as their relationship is many-to-many.

## Representations, negotiation, errors and logging

We did not develop a front-end representation of our API, because we wanted to prioritize the functionality. The information that is inputted and outputted to the API can be formatted as YAML, XML and JSON, as long as it is declared in the request header, because, any other format or undeclared formats will result in a specifically programmed error message. Every account, group, channel and message details, such as creation, edit or deletion, will be logged in the Cliques database.

## Composite service, dependencies and consumer

Because we chose to allow both minors and adults to access our chat service, we sought a way to help moderate channels in our non-adult groups. This naturally led us to a censoring service and of those available, we chose API Ninjas' profanity filter for its well-defined contract and its responses contained the fields we sought. Because it runs on all channels that don't have an adult gate, it was a necessary dependency for accessing messages within those.

## Authentication, authorization and integrity
Most actions are verified by the account submitting the request. An account does not have the authority to alter any information on behalf of another account, as any attempt will result in a programmed error message. A user can only log into an account by inputting the proper unique email and password to an account that is stored in the database, as it generates a unique Opaque bearer token to the specific account that is also stored in the database. With most request, the header needs to include the bearer token, so the API knows which account is making the request and does not mix up the requests.

## QA findings, corrections and residual risks

Tests show a number of possible improvements as well as where our service comports with industry standards. One of the previous improvements we had made was cleaning up stale Slim framework user tests. As of 2026-12-14, there are many residual risks remaining such as the absence of a test verifying whether an unauthorized request can still modify the database.

## Deployment, reproducibility and final release identifier

The steps to reproduce the project set up are extensively noted within the release-candidate.md file found in this very folder. Our deployed build fails to satisfy all project parameters outlined by the scope given to us within the course, but is being submitted nevertheless to showcase our capabilities at the time of the project. The deployed build exists on the `main` branch and is identified by commit `6bbb4d14926654eef5b1ed6c022887c295d2386b`. 

## Individual contributions with review/evidence links
### Ehsan Hussain
Assisted Alan at the start with small contributions, but lead the team towards the end.

Key elements worked on:
- Database implementation
- Front-end design
- GET request functionality
- POST request functionality
- PUT request functionality
- DELETE request functionality
- JSON/XML/YAML input/output formatting
- Authorization implementation
- Authentication implementation
- Final report

GitHub branch: https://github.com/Ehsan-Hussain-for-work/Cliques/tree/Ehsan's-branch

### Alan Telemishev
Lead the group, at the start and supported Ehsan by correcting his errors/misunderstandings.

Key elements worked on:
- Sofware structure
- GET request implementation/corrections
- POST request implementation/corrections
- PUT request corrections
- Error detection/implementation
- Composite service integration
- OpenAPI documentation
- QA report
- User report
- Final report

GitHub branches:
- https://github.com/Ehsan-Hussain-for-work/Cliques/tree/last-point-release-deploy
- https://github.com/Ehsan-Hussain-for-work/Cliques/tree/checlist-item3

## Challenges and lessons learned
There were many problems when developing the API, such as not understanding what was asked of us, tight time constraints and GitHub merge conflicts.

Among the various problems, we learned:
- We are not developing an entire website, but just the API and the means to display it.
- Not every database table needs a socket.
- How to implement a composite service.

## External references, licenses and AI-use disclosure
Some external references include the class lab documents, the provided website (https://511va.pages.dev/) templates, the composite service website (api-ninjas.com/api/profanityfilter) and any web search included AI summarized information.

Artificial Intelligence was used for bug fixing and in searching for industry standards for certain code-based implementations.

The composite service terms of service are outline at [API Ninjas' Terms of Service page](https://api-ninjas.com/tos).
The API developed falls under the MIT license.

© Pravish Sainath 2026
