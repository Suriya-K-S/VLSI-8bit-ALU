# 8-Bit ALU Using Verilog HDL

## Project Overview

This project implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

The ALU performs arithmetic and logical operations and generates status flags such as Carry and Zero.

## Operations Supported

| SEL | Operation   |
| --- | ----------- |
| 000 | ADD         |
| 001 | SUB         |
| 010 | AND         |
| 011 | OR          |
| 100 | XOR         |
| 101 | NOT         |
| 110 | Shift Left  |
| 111 | Shift Right |

## Inputs

| Signal | Width |
| ------ | ----- |
| A      | 8-bit |
| B      | 8-bit |
| SEL    | 3-bit |

## Outputs

| Signal      | Description   |
| ----------- | ------------- |
| RESULT[7:0] | ALU Output    |
| CARRY       | Carry Flag    |
| ZERO        | Zero Flag     |
| OVERFLOW    | Overflow Flag |

## Features

* Arithmetic Operations
* Logical Operations
* Shift Operations
* Carry Flag Generation
* Zero Flag Detection
* Combinational Logic Design

## Example

A = 10

B = 5

ADD Result = 15

SUB Result = 5

## Tools Used

* Verilog HDL
* Icarus Verilog
* VS Code
* GitHub

## Project Structure

RTL/
└── alu_8bit.v

TB/
└── alu_8bit_tb.v

## Author

Suriya K S

Electronics and Communication Engineering

Government College of Engineering, Erode

