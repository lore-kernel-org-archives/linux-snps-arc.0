Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA40606A326
	for <linux-snps-arc@archiver.kernel.org>; Mon,  7 Dec 2026 17:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I58RBimF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gm7pnQt/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wnfbSvJ23oN8A59XOUfuV78CJyH4+HMt3T2gQY9CxpA=; b=I58RBimFnjzrFlGdycbMLjCnZf
	Ox499FORlr02q94oFpt52K6pz3iHtCJCAGpDWhpBgw3M6tcM6NWPOqbwBN++x7LmWYcL53Z5k5Agn
	Zck+xIUKt0BtmEOu5OLB+BBVRJq/NphxscGR1U6ZL59CYaSfJBahRHe+95JqmivwanLErt85+ZCO9
	ts0duGOsPPfgU62C00zU7CH11p3YZAl3d8yctrM3zCb9Ti7IZQzWK7y1ygx1epEpe7sQTV8uIIiFI
	yAUz2Jom3Uhknx+skffATgIINiJcdlA8YzI1VLUeN9PKdj+oBOyK+wZi66SYcymC8gJ/hir1EwDCd
	jVWTBUhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac4k-00000006bjv-2KpW;
	Mon, 07 Dec 2026 17:00:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac4j-00000006bjM-1qjy
	for linux-snps-arc@lists.infradead.org;
	Mon, 07 Dec 2026 17:00:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 350DB43F26;
	Mon,  7 Dec 2026 17:00:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 498181F0093B;
	Mon,  7 Dec 2026 17:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662829;
	bh=T2vti2reg7w+CnI9BPFHPX0w6Ly4lheuWcEdstNrJkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gm7pnQt/dY0OtgfEU28TeBPRhTAFGmcpxuVXkfWgOxC+mhehOnq2IgFR+ZnGo8FAS
	 SnX0CaNJqllwdWdltp5l57LoX3rx5/CIsAyY0j6KXLYOYTfXDhEnwhhVeJV/lzzPlu
	 UWqAvPMeeayzUi3qu0UzR0XbUTM7MvYafGZ/dx50FPv6Kwqo80CVQQqfdwB1e7XQAX
	 E8WXo8ORBagoz9dXZTsDwuiejnyapFkeYsyKUaKF4Ry9ofc+mtbuSr4DSIbPSCH0Wb
	 Ztk3we85ZBGgKxxSATkA0CFSrQlZQXLslTTTpn4V8l3ViEuEs5o3RmB3usGPCavhdH
	 RAJeR1sZ3zFcw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vineet Gupta <vgupta@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Ke Zhang <m202171830@hust.edu.cn>,
	linux-snps-arc@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 10/10] serial: arc_uart: Avoid storing ERR_PTR in port->membase
Date: Mon,  7 Dec 2026 16:58:27 +0000
Message-ID: <20261207165913.619240-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207165913.619240-1-lee@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arc_serial_probe() assigns the return value of
devm_platform_ioremap_resource() directly to port->membase before
checking IS_ERR().  If mapping fails, the static arc_uart_ports entry
retains an ERR_PTR value that console code tests only against NULL,
resulting in an invalid pointer dereference.

Validate the mapped pointer in a local variable before storing it in
port->membase.

Fixes: 8ab5fc55d7f6 ("serial: arc_uart: fix of_iomap leak in `arc_serial_probe`")
Closes: https://sashiko.dev/#/bug/linux-f8b0383b-3b62-4e9f-a7b2-9aa2f5cb1340
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/arc_uart.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/arc_uart.c b/drivers/tty/serial/arc_uart.c
index ca07c11844de..55526de22e4a 100644
--- a/drivers/tty/serial/arc_uart.c
+++ b/drivers/tty/serial/arc_uart.c
@@ -570,6 +570,7 @@ static int arc_serial_probe(struct platform_device *pdev)
 	struct device_node *np = pdev->dev.of_node;
 	struct arc_uart_port *uart;
 	struct uart_port *port;
+	void __iomem *membase;
 	int dev_id, ret;
 	u32 val;
 
@@ -601,11 +602,12 @@ static int arc_serial_probe(struct platform_device *pdev)
 	}
 	uart->baud = val;
 
-	port->membase = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(port->membase)) {
+	membase = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(membase)) {
 		/* No point of dev_err since UART itself is hosed here */
-		return PTR_ERR(port->membase);
+		return PTR_ERR(membase);
 	}
+	port->membase = membase;
 
 	port->irq = irq_of_parse_and_map(np, 0);
 
-- 
2.56.1.915.g69d5ec7298-goog


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
