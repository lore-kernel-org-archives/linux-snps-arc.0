Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31EE606A682
	for <linux-snps-arc@archiver.kernel.org>; Sat,  5 Dec 2026 06:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zoi5ptHO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqPv4E/o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EEFCkT209aYjiXcJRG5kW+A42BUpJucOB0uuVY67nuI=; b=Zoi5ptHOBxaBKeLz/nSnOtlI31
	/slE0Er7rKzscJHtkYWm55qnxzjupeVtfr51Nk0Ekenue3yPzAnRcUrrYSynexuNJx0HJPSyxuk3/
	VlR/Q+QOov7JVjvgU6ConaJLVdWORuRhpJvNbh4DQNYwF/Ip+DucVb3HiDYo2c/68Mq1Bdxn9EGcv
	S/VipRmEd3PnTyV/g6AR6bRn36mlt8HgSu1RBDrT6AvqTzkUec/2lSQlkmRwwNWICzkh9YkvH0X9P
	51x6HkhBfN03QowN7oGqbP9hrQ+Nbrj48v9IVRA+pusJy6O1cgDZAo8QJbYKYPWNXw/nQPrcCj14C
	txVCyRsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjOo-000000024Tj-2lzR;
	Sat, 05 Dec 2026 06:37:34 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjOm-000000024TO-1P2f
	for linux-snps-arc@lists.infradead.org;
	Sat, 05 Dec 2026 06:37:33 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1a3c08d6928so2534351c88.0
        for <linux-snps-arc@lists.infradead.org>; Fri, 04 Dec 2026 22:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452651; x=1797057451; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1X3DP1txvqKlyWAxOuLJ0I0oHZScT1ILC9/dj57ZjE=;
        b=yqPv4E/ouDeKmbiG96UEm1jTkBWPgAtGI1Wo9+NW6BhOoyGLMPLDozKTGx2+xGyz6G
         xqX3dpyEjT9bxYPuzoB6RZuVBCuWcmSu7mH37t9vjKfethl9d3zdMKoP0xnqUvKWQmqY
         Cmgi9sfi98pE014O9eeufVXZJ1b81NuWJPArN2qCvOJhCG7iivySmS++aRUih8shG6tz
         DdmE34DP/sMUG5O/whS95KmweUK70E4IjwlralZdyA/Q7RF/ovv7/G5B2zifvweeGCwK
         fypIZSbscThY3JPvw9QlfnL0jbLsBK6ZZYewAVB9Edm46ANFuHauvqI/Um5RGhTrH1WY
         itpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452651; x=1797057451;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1X3DP1txvqKlyWAxOuLJ0I0oHZScT1ILC9/dj57ZjE=;
        b=GMs6LWKOVxehG7NB9mJ3ATk76q441XmhxIc84RUyVk8meaJzxgqHeBm6mpLb3CmI05
         IlLLG/Cn186FDVi7X5dsVSANr4IyNaH/ZvHRSMzrgU3eelbzL8/5QHWjGPUZcImchMoG
         9byQ0EWCPUx75tWy9zt06scyn3J268D2/ONwNAoByFwBEzBfveBg1pzH78+LzTTiNpXa
         +i9ELNXUVCr70B604XLvEFL/+PbN/AIy+ARGbypuZaWhpICUGVxnrQvX1eVWvQZrH9ho
         NPb8PP4jATf6yA7w9fRDz4kHC0VTjxPbtVFeC1W1ZtQ0oN2Ui5us6EluuhgN7+tCkoZP
         uXcw==
X-Forwarded-Encrypted: i=1; AL+hErH3G8TNP/j2twF45EU9XiFq7JtMXHr8fANmauSeE0RY1WWUuh96tjSXONa/lb2XEOji5tmpYC7YR+8Ldp+HKw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/T+T33QQV7Pn6TlHbpFEI2jt18UTi7mRSoleFcN+gbw8s1tB0f
	UttVqZZ+KaaknqRIiv+RSNPVmQSd7jxn7Irqrp1+EMmnK+aQuGhRiDY3oYdxKe6D
X-Gm-Gg: AZFdTZewYqFwcHbfpV57veIN8fzvplPdFb+Ep2dkFnPL27AVvBN+yMfsjzkgNxrouwW
	pT6PXQm0GYWEDOQpUlC6RCiM0srU4pb0xqQT6Z21dbMKpHk++TJQ0ER4VoZ4oLj9jjUsc/QQh3u
	tl6ghiGh8REB3f57rbyzv5iK1N+bdTa6s8qq0/Rm/VZ5gpM8sa5xKsJOf0JUXPifaxrsXkl9euw
	xCgnt0mscRUQU4JSpah4oWATAyr5gcWDKDA+X5nKArm4bR4B0fOdIMr0vkY+Esp0JAAljIejyLM
	ExxPtfotw+uAbKz6JTSOMN0FCPXe74cA4MoquQAOUXBLTbMJSaU8VqnUsjWzQ1lUuugko7bCMxf
	O2SriVYDP272lgTBIy4peObRuGbvxEG2hKk7ybFcj1H2wRRceRDKEhNeaO2Lt3c2LABO/K0StA7
	r9JxlAkyqB78foipP/FTL75dbNDSV67faTBklsiRdakZL3hcNSPiioGOZYPUXJg7wLKPkLRrCSy
	xIX3Or3qicOmbfPSGfFbvdJvvjIeusWlOy8hKXFAH2MluY90+cM7Z+pXFJIbCNbT6/JB6DmMCUy
	nn7UzwCA6JEdnyzDjOdzV9c6IDvUW5FRJjVZB4/2CtlWJXU0r1gGPc3/vLIi469VNhI=
X-Received: by 2002:a05:701b:42c9:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1b5d7239171mr4097117c88.28.1796452651394;
        Fri, 04 Dec 2026 22:37:31 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm13633752c88.5.2026.12.04.22.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:37:30 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Vineet Gupta <vgupta@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-snps-arc@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ARC: unwind: Serialize module unwind table updates
Date: Fri,  4 Dec 2026 22:37:20 -0800
Message-Id: <20261205063720.2523881-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_223732_382188_B22A6BA3 
X-CRM114-Status: GOOD (  15.79  )
X-Spam-Score: -1.8 (-)
X-BeenThere: linux-snps-arc@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux on Synopsys ARC Processors <linux-snps-arc.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-snps-arc/>
List-Post: <mailto:linux-snps-arc@lists.infradead.org>
List-Help: <mailto:linux-snps-arc-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-snps-arc>,
 <mailto:linux-snps-arc-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-snps-arc" <linux-snps-arc-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

unwind_add_table() and unwind_remove_table() say they must be called with
module_mutex held. Since commit 75676500f8298 ("module: make locking more
fine-grained."), the module loader calls module_finalize() and
module_arch_cleanup() without it. So the updates of root_table.link and
last_table are not serialized.

Two module loads at the same time can link their tables to the same last
table, so one table drops out of the list while last_table may still
point to it. When that module is removed, its table is freed, and the
next load writes through last_table into freed memory. Concurrent
removals can likewise unlink a table through one that another removal
has freed.

Serialize the list updates and the frees with a private mutex. Both
callers run in process context.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 75676500f829 ("module: make locking more fine-grained.")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (arc
    haps_hs_smp_defconfig, GCC 14.2). checkpatch.pl is clean. Not runtime-
    tested, and there is no reproducer. I do not have this hardware.

 arch/arc/kernel/unwind.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/arc/kernel/unwind.c b/arch/arc/kernel/unwind.c
index 6fdc751f906e..f2aff90fb811 100644
--- a/arch/arc/kernel/unwind.c
+++ b/arch/arc/kernel/unwind.c
@@ -12,6 +12,7 @@
 
 #include <linux/sched.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/memblock.h>
 #include <linux/sort.h>
 #include <linux/slab.h>
@@ -354,8 +355,8 @@ static void *unw_hdr_alloc(unsigned long sz)
 }
 
 static struct unwind_table *last_table;
+static DEFINE_MUTEX(unwind_mutex);
 
-/* Must be called with module_mutex held. */
 void *unwind_add_table(struct module *module, const void *table_start,
 		       unsigned long table_size)
 {
@@ -382,11 +383,13 @@ void *unwind_add_table(struct module *module, const void *table_start,
 	unw_debug("Table added for [%s] %lx %lx\n",
 		module->name, table->core.pc, table->core.range);
 #endif
+	mutex_lock(&unwind_mutex);
 	if (last_table)
 		last_table->link = table;
 	else
 		root_table.link = table;
 	last_table = table;
+	mutex_unlock(&unwind_mutex);
 
 	return table;
 }
@@ -421,7 +424,6 @@ static int unlink_table(void *arg)
 	return 0;
 }
 
-/* Must be called with module_mutex held. */
 void unwind_remove_table(void *handle, int init_only)
 {
 	struct unwind_table *table = handle;
@@ -430,18 +432,21 @@ void unwind_remove_table(void *handle, int init_only)
 	if (!table || table == &root_table)
 		return;
 
+	mutex_lock(&unwind_mutex);
 	if (init_only && table == last_table) {
 		table->init.pc = 0;
 		table->init.range = 0;
+		mutex_unlock(&unwind_mutex);
 		return;
 	}
 
 	info.table = table;
 	info.init_only = init_only;
 
-	unlink_table(&info); /* XXX: SMP */
+	unlink_table(&info);
 	kfree(table->header);
 	kfree(table);
+	mutex_unlock(&unwind_mutex);
 }
 
 #endif /* CONFIG_MODULES */

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
