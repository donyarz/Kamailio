# از ایمیج رسمی Fluentd به عنوان Base Image استفاده کنید
FROM fluent/fluentd:v1.16.3-debian-1.0

# --- گام جدید: نصب پلاگین ---

# ۱. تغییر کاربر به root برای نصب پلاگین
# این کار مشکل Errno::ENOENT را در حین ساخت ایمیج حل می کند
USER root

# ۲. نصب پلاگین با استفاده از gem (چون fluent-gem هم از همان مشکلات کاربر رنج می برد)
# از دستور gem به جای fluent-gem استفاده می کنیم.
# همچنین flag --no-user-install را اضافه می کنیم تا پلاگین در مسیر سیستمی نصب شود.
RUN gem install fluent-plugin-record-modifier --no-user-install

# ۳. بازگشت به کاربر fluent برای اجرای امن کانتینر
USER fluent

# --- گام های اختیاری شما ---
# این بخش را فقط اگر می خواهید فایل fluent.conf به صورت ثابت در ایمیج باشد، نگه دارید.
# اگر ترجیح می دهید از Mount کردن Volume استفاده کنید، این خط را حذف کنید.
COPY fluentd.conf /fluentd/etc/fluentd.conf