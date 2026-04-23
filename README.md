\# AWS EC2 Docker Deployment



\## Project Description

This project demonstrates a complete, real-world DevOps deployment pipeline. It involves containerizing a Python Flask web application using Docker, provisioning a cloud server (Amazon EC2), configuring network security groups, setting up a relational database (MySQL), and deploying the containerized application to the public internet.



\--------------------------------------------------------------------------------------------



\## Architecture Diagram

```text

\[Local Environment]       \[Source Control]                \[AWS Cloud - EC2 Instance]

&#x20;      |                         |                                    |

&#x20;  (Code \& Test) ----Push----> (GitHub) ----Clone----> (Ubuntu Server `t3.micro`)

&#x20;                                                                     |

&#x20;                                                         +-----------------------+

&#x20;                                                         |    --network host     |

&#x20;                                                         |  \[Docker Container]   |

&#x20;                                                         |     (Flask App)       |

&#x20;                                                         |          |            |

&#x20;                                                         |          v            |

&#x20;                                                         |  \[Localhost MySQL]    |

&#x20;                                                         |    (employee\_db)      |

&#x20;                                                         +-----------------------+



\--------------------------------------------------------------------------------------------



Prerequisites

To run this project, you will need:



\-An active AWS Account (Free Tier eligible).



\-Git installed locally to manage source code.



\-Docker installed locally for testing, and on the EC2 instance for production.



\-An SSH Client (like WSL/Linux terminal) to connect to the AWS server.



\--------------------------------------------------------------------------------------------





**Setup Instructions**

\-Launch an Ubuntu t3.micro EC2 instance.



\-Create an SSH Key Pair (.pem) and download it securely.



\-Configure a Security Group with Inbound Rules:



\-Port 22 (SSH) from Anywhere (0.0.0.0/0)



\-Port 5000 (Custom TCP) from Anywhere (0.0.0.0/0)





**Configure the EC2 Server**

Connect to the server via SSH:

&#x20;\[ ssh -i "your-key.pem" ubuntu@<YOUR\_PUBLIC\_IP>  ]





Update the server and install Docker and MySQL:

\[

sudo apt update

sudo apt install -y docker.io mysql-server

sudo systemctl start docker

sudo systemctl start MySQL

]



**Database Configuration**

sudo mysql

\[

CREATE DATABASE employee\_db;

CREATE USER 'db\_user'@'localhost' IDENTIFIED BY 'Passw0rd';

GRANT ALL PRIVILEGES ON employee\_db.\* TO 'db\_user'@'localhost';

FLUSH PRIVILEGES;

USE employee\_db;

CREATE TABLE employees (id INT AUTO\_INCREMENT PRIMARY KEY, name VARCHAR(100));

INSERT INTO employees (name) VALUES ('Live on AWS');

]





**Deploy the Application**:

Clone the repository, build the Docker image, and run the container using the host network to allow communication with the local MySQL service:



\[

git clone <YOUR\_GITHUB\_REPO\_URL>

cd aws-ec2-docker-deployment

docker build -t my-devops-app .

docker run -d --network host --name prod-app my-devops-app

]



\--------------------------------------------------------------------------------------------



**Verification Steps:**

Run docker ps on the EC2 instance to ensure the container status is Up.



Open a web browser and navigate to\[ http://<YOUR\_EC2\_PUBLIC\_IP>:5000 ]. You should see the application's welcome message.



Navigate to\[ http://<YOUR\_EC2\_PUBLIC\_IP>:5000/read from database ] to verify the application is successfully querying the MySQL database.













