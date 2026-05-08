<div class="col-md-3 left_col menu_fixed">
          <div class="left_col scroll-view">
            <div class="navbar nav_title" style="border: 0;">
              <a href="index.html" class="site_title"> <span>Admin!</span></a>
            </div>

            <div class="clearfix"></div>

            <!-- menu profile quick info -->
            <div class="profile clearfix">
              <div class="profile_pic">
                
              </div>
              <div class="profile_info">
                <span>Welcome : <?php echo (isset($_SESSION['name']))?$_SESSION['name']:"" ?> </span>
                
              </div>
            </div>
            <!-- /menu profile quick info -->

            <br />

            <!-- sidebar menu -->
            <div id="sidebar-menu" class="main_menu_side hidden-print main_menu">
              <div class="menu_section">
                <h2>Bảng Điều Khiển</h2>
                <ul class="nav side-menu">
                  <li><a class="" href="../home"><i class="fa fa-home"></i> Home</a></li>
                  <?php if($role_id ==1 ): ?>
                  <li><a href="../don-hang"><i class="fa fa-anchor"></i>Sản phẩm đơn hàng</a></li>
                  <li><a><i class="fa fa-users"></i></i>Thông tin tài khoản <span class="fa fa-chevron-down"></span></a>
                    <ul class="nav child_menu">
                      <li><a href="../admin">Quản trị</a></li>
                     
                    </ul>
                  </li>
                  <?php endif; ?>
                  
                  <li><a href="../danh-muc"><i class="fa fa-anchor"></i> Danh Mục</a></li>
                  <li><a href="../san-pham"><i class="fa fa-truck"></i> Sản phẩm </a></li>
                  <li><a href="../san-pham-ban-chay"><i class="fa fa-truck"></i> Sản phẩm bán chạy </a></li>
                  <li><a href="../tin-tuc"><i class="fa fa-bar-chart"></i> Tin Tức </a></li>
                </ul>
              </div>
            </div>
            <!-- /sidebar menu -->

            <!-- /menu footer buttons -->

            <!-- /menu footer buttons -->
          </div>
        </div>
