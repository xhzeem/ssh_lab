#!/bin/bash
service ssh start
ttyd -p 8001 su - webuser
