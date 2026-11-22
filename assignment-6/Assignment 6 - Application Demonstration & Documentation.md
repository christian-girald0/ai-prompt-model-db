# ***Assignment 6: Application Demonstration & Documentation***

------

## **Group 31: AI Prompt & Model Management System**


Christian Giraldo - 169110771
Sehaj Grewal - 169091023


CP363: Database I 
Professor: Haytham Qushtom


Wilfrid Laurier University
November 22, 2026

---


---

## Queries 

![alt text](references/active_models.png)


## Views

![alt text](references/billing_view.png)


## Conversation Cost

![alt text](references/conversation_cost.png)

## Tables

![alt text](references/human_table.png)


## Adding values to a table

Adding a value without a default constraint, results in an error: 
![alt text](references/adding_human_wrong.png)

Otherwise, it goes through: 
![alt text](references/adding_human.png)

Final table after adding a test human:
![alt text](references/human_after_insertion.png)

To delete an entry that's still referenced fails per constraints:
![alt text](references/deleting_human_wrong.png)

But, when deleting one without references:
![alt text](references/deleting_human.png)

To edit an entry:

Original:
![alt text](references/human_before_change.png)

Edited: 
![alt text](references/human_after_change.png)


## Procedures

![alt text](references/human_report.png)
