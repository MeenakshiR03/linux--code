#!/bin/bash
while true
do
echo " 1.  check prime or not"
echo " 2. check leap year"
echo " 3. current date and time "
echo " 4. Armstrong number "
echo "5.  exit "
echo "enter the choice :"
read ch
case $ch in
1)
echo "enter student's mark: "
read mark
isprime=1
if (( mark <= 2 ))
then isprime=0
else
for ((i=2; i<mark; i++)) do
if (( mark % i == 0 )) then
isprime=0
break
fi
done
fi
if (( $isprime ==1 ))
then
echo "prime"
else
echo "not prime"
fi  
;;
2)
read -p "enter year:" yr
if (( yr % 400 == 0 || ( yr % 4 == 0) && (yr %  100 != 0) ))
then
echo "leap year" 
else
echo "not a leap year"
fi
;;
3)
echo "Current date:"
date +%d-%m-%y
echo "current time:"
date +%H-%M-%S
;;
4)
read -p "enter the number:" num
temp=$num
sum=0
digit=${#num}
while [ $temp -gt 0 ]
do
rem=$((temp % 10))
sum=$((sum + rem ** digit))
temp=$((temp / 10))
done
if [ $sum -eq $num ]
then 
echo "armstrong number"
else
echo " not an armstrong number"
fi
;;
5)
echo "exiting....."
exit
;;
*)
echo "enter a valid choice"
esac
done
