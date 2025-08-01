<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="homepage.aspx.cs" Inherits="Employee_Management_System.homepage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <section>
        <img src="imgs/home-bg.png" class="img-fluid"/>
    </section>

    <section class="container">
        <div class="row">
            <div class="col-12">
                <center>
                    <h2>Our Features</h2>
                    <p>Our Primary Features-</p>
                </center>
            </div>    
        </div>
        <div class="row">
            <div class="col-md-4">
                <center>
                    <img width="150px" src="imgs/bg1.jpeg" />
                    <h4>Employee Management</h4>
                    <p class="text-justify">We provide online employee management service for managing workforce activities efficiently.</p>
                </center>
            </div>
            <div class="col-md-4">
                <center>
                    <img width="150px" src="imgs/leave.png" />
                    <h4>Leave Application</h4>
                    <p class="text-justify">We provide employees with a platform to apply for leaves hustle-free. The system also keeps employees upto date on leave days due.</p>
                </center>
            </div>
            <div class="col-md-4">
                <center>
                    <img width="130px" src="imgs/pnr.png" />
                    <h5>Perfomance Reviews And Reports</h5>
                    <p class="text-justify">The Management Employee usability of this platform paves way for work assessment and reporting.</p>
                </center>
            </div>
        </div>
    </section>

    <section>
        <img src="imgs/banner.png" class="img-fluid"/>
    </section>

</asp:Content>
