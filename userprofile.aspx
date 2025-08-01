<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="userprofile.aspx.cs" Inherits="Employee_Management_System.userprofile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container-fluid">
        <div class="row">
            <div class="col-md-5">
                <div class="card">
                    <div class="card-body">

                        <div class="row">
                            <div class="col">
                                <center>
                                    <img width="100px" src="imgs/employee.png" />
                                </center>
                            </div>


                        </div>
                        <div class="row">
                            <div class="col">
                                <center>
                                    <h3>Your Profile</h3>
                                    <span>Employment Contract Status - </span>
                                    <asp:Label class="badge badge-pill badge-info" ID="Label1" runat="server" Text="Contract Status"></asp:Label>
                                </center>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <hr />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <label>Full Name</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox1" runat="server" placeholder="Full Name"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label>Date of Hire</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox2" runat="server" TextMode="Date" ></asp:TextBox>
                                </div>
                            </div>


                        </div>


                        <div class="row">
                            <div class="col-md-6">
                                <label>Contact Number</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox3" runat="server" TextMode="Phone" placeholder="Contact Number"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label>Email</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox4" runat="server" TextMode="Email" placeholder="gudot@imgsol.co.zw" ></asp:TextBox>
                                </div>
                            </div>


                        </div>


                        <div class="row">
                            <div class="col-md-4">
                                <label>Department</label>
                                <div class="form-group">
                                    <asp:DropDownList ID="DropdownList1" runat="server" class="form-control" >
                                        <asp:ListItem Text="Select" Value="select"></asp:ListItem>
                                        <asp:ListItem Text="Software Development" Value="Software Development"></asp:ListItem>
                                        <asp:ListItem Text="Web Development" Value="Web Development"></asp:ListItem>
                                        <asp:ListItem Text="HR" Value="HR"></asp:ListItem>
                                        <asp:ListItem Text="Finance Division" Value="Finance Division"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Gender</label>
                                <div class="form-group">
                                    <asp:DropDownList ID="DropdownList2" runat="server" class="form-control" >
                                        <asp:ListItem Text="Select" Value="select"></asp:ListItem>
                                        <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                                        <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Work Office</label>
                                <div class="form-group">
                                    <asp:DropDownList ID="DropdownList3" runat="server" class="form-control" >
                                        <asp:ListItem Text="Select" Value="select"></asp:ListItem>
                                        <asp:ListItem Text="Arrundale Village" Value="Arrundale Village"></asp:ListItem>
                                        <asp:ListItem Text="Remote" Value="Remote"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>


                        </div>


                        <div class="row">
                            <div class="col">
                                <label>Home Address</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox5" runat="server" placeholder="Full Address" TextMode="MultiLine" Rows="2"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                               <center><span class="badge badge-pill badge-info">Login Credentials</span></center>
                            </div>


                        </div>


                        <div class="row">
                            <div class="col-md-4">
                                <label>Employee ID</label>
                                <div class="form-group">
                                    <asp:TextBox class="form-control" ID="TextBox6" ReadOnly="true" runat="server" placeholder="Employee ID"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Old Password</label>
                                <div class="form-group">
                                    <asp:TextBox class="form-control" ID="TextBox7" runat="server" ReadOnly="true" TextMode="Password" placeholder="Password" ></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>New Password</label>
                                <div class="form-group">
                                    <asp:TextBox class="form-control" ID="TextBox8" runat="server" TextMode="Password" placeholder="Password" ></asp:TextBox>
                                </div>
                            </div>


                        </div>

                        <center>
                                <div class="form-group">
                                    <asp:Button class="btn btn-primary btn-block btn-lg" ID="Button1" runat="server" Text="Update" />
                                </div>
                        </center>


                    </div>

                </div>


                <a href="homepage.aspx"><--Back To Home<br /><br /></a>
            </div>

            <div class="col-md-5">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                <center>
                                    <img width="100px" src="imgs/leave.png" />
                                </center>
                            </div>
                </div>
                        <div class="row">
                            <div class="col">
                                <center>
                                    <h3>Your Leave Schedule</h3>
                                    <span>Information about your leave - </span>
                                    <asp:Label class="badge badge-pill badge-info" ID="Label2" runat="server" Text="Leave Status"></asp:Label>
                                </center>
                            </div>
                </div>

                        <div class="row">
                            <div class="col"><hr /></div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <asp:GridView class="table table-striped table-bordered" ID="GridView1" runat="server"></asp:GridView>
                            </div>
                        </div>
                    </div>
                </div>
                
                
            </div>
            
            

        </div>

    </div>


</asp:Content>
