# **TASK 1** 

# **Blinkit Delivery SLA Analysis**

## **Part A: Requirements and KPI**

Project 1 \| Requirements and Business Understanding

| Stakeholder | Interest | Influence | Group | Action |
| :---- | :---- | :---- | :---- | ----- |
| Regional Operation Directors  | High | High | Manage Closely | Review performance and approve operational changes |
| Dark Store Managers | High | High | Manage Closely | Identify local delivery problems  |
| Rider Fleet Lead | High | High | Manage Closely | Review rider availability and shift coverage |
| Finance Team | Low | High | Keep Satisfied | Review costs of proposed changes  |
| Data Team | High | High | Manage Closely | Prepare and verify the analysis |
| Category Team | High | Low | Keep Informed | Review product category performance |

* The stakeholder analysis helps identify the people who are interested in the Blinkit delivery performance project and the people who have the power to make decisions. The regional operations director, cluster managers, rider fleet lead and data analytics team will be closely involved because they play an important role in understanding and improving delivery performance.   
    
    
                         **TASK 2**

  #    **Better Questions and Playback**

BETTER QUESTIONS 

**Q1** *"Do you want a bar chart or a line chart?"*  **to  What type of decision you are going to make with this?**  
**Q2** *"Should it be real-time?"*  **to What is hard? What do you do today?**  
**Q3** *"Do you need every late order listed?"*  **to How often do you want to know about?**

PLAYBACK   
The director has asked me to identify the reasons why Blinkit's 10-minute delivery promise is not being met, for that I will identify the cities, store clusters, time periods and product categories where delivery performance is low. The main goal is to analyse Blinkit's delivery performance against the 10-minute target.

**TASK 3**

**Ask → Need → Build**

| ASK | NEED | BUILD |
| :---: | :---: | :---: |
| A real-time dashboard for delivery performance | Know within days, not months, which cluster needs attention | A weekly view by cluster and hour band |
| Analyse why the 10-minute delivery promise is slipping | Identify cities,clusters and time periods with low delivery compliance | SQL analysis showing delivery compliance by city,cluster and hour band |
| Prepare a report on delivery performance | Understand which product categories and areas need improvement | Google Sheets of statistical analysis and a final written report |

**"\[Stakeholder\] needs to \[action\] \[frequency\] so that \[outcome\]."** 

Regional Operations Director needs to identify low-performing clusters and hour bands frequently so that to focus on problematic areas and to improve delivery performance.

**TASK 4**

| FIELD  | WHAT IT MEANS? |
| ----- | ----- |
| Name	 | 10-Minute Delivery Compliance  |
| Definition | It measures the percentage of total delivered orders within 10 minutes delivery time. |
| Question Answered | What percentage of delivered orders are completed within 10 minutes?  |
| Formula | $\frac{Delivered\ orders\ <=\ 10\ minutes\ }{Total\ number\ of\ delivered\ orders}$x 100 |
| Counted On | Delivered orders only by excluding cancelled and return orders. |
| Date Used | Order Date (to verify against dataset)  |
| Cut By | City, cluster, hour band, product category  |
| Target | Atleast 80% of delivered orders should met the 10minutes delivery time. |
| Deadline | The deadline for achieving the target will be decided by the Regional Operations Director.  |
| Starting Point | As it is mentioned in question about overall compliance which is 79.01% |
| Owner  | Regional Operations Director and Data Team  |
| Source | Provided Blinkit delivery dataset  |

**BOUNDARY NOTE ON WHY \<=10 BUT not \<10?**  
It is because when we use \<10 it will exclude the delivery which is done on exact 10 minutes and include only delivery happens in less than 10 minutes and when we use \<=10, it will include all the delivery which happens in less than 10 minutes or exactly happens on 10 minutes.

**TASK 5**  
**1\. Decision Log**

| Date  | What was decided | Roles agreed | Why it matters |
| :---- | :---- | :---- | :---- |
| \[Actual Date\] | Use delivery\_minutes\<=10 but not the \<10. | Analyst and Regional Operations Director | The 10-minute delivery promise allows orders completed in exactly 10 minutes to be counted as successful. Using \<=10 ensures these orders are included in the compliance calculation.  |
| \[Actual Date\] | Count only delivered orders which completed within 10 minutes. | Analyst and Data Team | Cancelled orders do not have a delivery time and including them might give incorrect answers. |
| \[Actual Date\] | Analyse delivery performance by city,cluster,hour band,and product category. | Regional Operations Director and Data team | Helps to identify where and when delivery performance is low. |
| \[Actual Date\] | Prepare weekly delivery performance analysis. | Regional Operations Director and Data Team | A weekly review helps to identify delivery problems and give the operations team to take action. |

**2\. Out of Scope**

1. Real-time delivery tracking: Building a live system to track every delivery  
   *Why \-* Our project focuses on analysing existing delivery data rather than developing a live tracking application.  
     
2. Rider Management: Assigning riders, changing their shifts or managing their daily activities.  
   *Why* \- There are operational responsibilities and are outside our data analysis work.  
   