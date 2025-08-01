<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminemployeemanagement.aspx.cs" Inherits="Employee_Management_System.adminemployeemanagement1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script type="text/javascript">

    $(document).ready(function () {
        $(".table").prepend($("<thead></thead>").append($(this).find("tr:first"))).dataTable();
    });
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container-fluid">
        <div class="row">
            <div class="col">
                <div class="card">
                    <div class="card-body">

                        <div class="row">
                            <div class="col">
                                <center>
                                    <h4>Employee Details</h4>
                                </center>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <center>
                                    <img width="150px" src="imgs/employee.png" />
                                </center>
                            </div>


                        </div>
                        
                        <div class="row">
                            <div class="col">
                                <hr />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-3">
                                <label>Employee ID</label>
                                <div class="form-group">
                                    <div class="input-group">
                                        <asp:TextBox CssClass="form-control" ID="TextBox1" runat="server" placeholder="ID"></asp:TextBox>
                                        <asp:LinkButton class="btn btn-primary " ID="LinkButton1" OnClick="Button2_Click" runat="server" Text="Go" ><i class="fas fa-check-circle"></i></asp:LinkButton>
                                        
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Full Name</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox2" runat="server" placeholder="Full Name" ReadOnly="false" ></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-5">
                                <label>Contract Status</label>
                                <div class="form-group">
                                    <div class="input-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox7" runat="server" placeholder="Active" ReadOnly="false" ></asp:TextBox>
                                    <asp:LinkButton class="btn btn-success mr-1 ml-1" ID="Button3" runat="server" Text="A" ><i class="fas fa-check-circle"></i></asp:LinkButton>
                                    <asp:LinkButton class="btn btn-warning mr-1" ID="Button5" runat="server" Text="L" ><i class="far fa-pause-circle"></i></asp:LinkButton>
                                    <asp:LinkButton class="btn btn-danger mr-1" ID="Button6" runat="server" Text="T" ><i class="fas fa-times-circle"></i></asp:LinkButton>
                                    </div>
                                </div>
                            </div>


                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <label>Date Of Hire</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox3" runat="server" ReadOnly="true"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Contact Number</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox4" runat="server" ReadOnly="true"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Email</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox8" runat="server" ReadOnly="true" ></asp:TextBox>
                                </div>
                            </div>


                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <label>Department</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox9" runat="server" ReadOnly="true" ></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Gender</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox10" runat="server" ReadOnly="true" ></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Work Office</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox11" runat="server" ReadOnly="true" ></asp:TextBox>
                                </div>
                            </div>


                        </div>

                        <div class="row">
                            <div class="col-md-12">
                                <label>Home Address</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="TextBox6" runat="server" ReadOnly="true" TextMode="MultiLine" row="2" ></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-12">
                                <asp:Button ID="Button4" class="btn btn-danger btn-block" runat="server" Text="Delete Employee Permanently" OnClick="Button4_Click" />
                            </div>
                        </div>
                    </div>

                </div>


                <a href="homepage.aspx"><--Back To Home<br /><br /></a>
            </div>

            <div class="col">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                <center>
                                    <h4>List Of Employees</h4>
                                </center>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col"><hr /></div>
                        </div>

                        <div class="row">
                            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:emsDBConnectionString %>" SelectCommand="SELECT [employee_id], [contract_status], [home_address], [work_office], [gender], [department], [email], [contact_number], [full_name], [date_of_hire] FROM [employee_master_tbl]" ></asp:SqlDataSource>
                            <div class="table-responsive">
                                 <asp:GridView class="table table-striped table-bordered" ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="employee_id" DataSourceID="SqlDataSource1">
                                     <Columns>
                                         <asp:BoundField DataField="employee_id" HeaderText="employee_id" ReadOnly="True" SortExpression="employee_id" />
                                         <asp:BoundField DataField="contract_status" HeaderText="contract_status" SortExpression="contract_status" />
                                         <asp:BoundField DataField="home_address" HeaderText="home_address" SortExpression="home_address" />
                                         <asp:BoundField DataField="work_office" HeaderText="work_office" SortExpression="work_office" />
                                         <asp:BoundField DataField="gender" HeaderText="gender" SortExpression="gender" />
                                         <asp:BoundField DataField="department" HeaderText="department" SortExpression="department" />
                                         <asp:BoundField DataField="email" HeaderText="email" SortExpression="email" />
                                         <asp:BoundField DataField="contact_number" HeaderText="contact_number" SortExpression="contact_number" />
                                         <asp:BoundField DataField="full_name" HeaderText="full_name" SortExpression="full_name" />
                                         <asp:BoundField DataField="date_of_hire" HeaderText="date_of_hire" SortExpression="date_of_hire" />
                                     </Columns>
                                 </asp:GridView>
          
                            </div>
                        </div>
                    </div>
                </div>
                
                
            </div>
            
            

        </div>

    </div>

</asp:Content>
