// SPDX-License-Identifier: MIT
// Solidity program
// to store
// Employee Details
pragma solidity >=0.5.0 <0.9.0;

// Creating a Smart Contract
contract StructDemo{

// Structure of employee
struct medical{
	// State variables
	uint bid;
	string date;
	string  des;
	string file;
	uint aid;
}

medical []emps;


// Function to add
// addrecords details
function addrecords(uint bid, string memory date,string memory d,string memory f,uint aid) public{
	medical memory e =medical(bid, date,d, f,aid);
	emps.push(e);
}








}
