Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB475606A322
	for <linux-snps-arc@archiver.kernel.org>; Mon,  7 Dec 2026 17:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mvXho0SV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KygKI+vL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tlnHjJ+p1oYBs758Xk4POgepWuHfb6+E+6a/su5UbV8=; b=mvXho0SVB0NYPxqpusj9dge9IH
	iWRlIOijZXGrAJ/TbzSES3RtESuqiMQAYvX+mhpUJvjzrbU2Le8rzuQcM5zPMlQ9lX9tKfxxk5f4X
	XTtaZUXxFP1mk0rfli2LM7mxBATGsegeKgIdFwaCB6G+fp3LJGzdkly2Ay4WspdYf9wCLhtuLfSCz
	Wn15TvvpT8Fa5cOa2PJHKfTIQsell0FCUHfJ0T5/1BcVK6QjjEtX1oo7b42CbamkaDV5oIUhepNxf
	9NvvEbhh5kSbvr+G2SGEzXfDlh+VfkT2hJ510OYvoHaQsfG95L45SSmtATa7tXFGG2e8dWsRJ0jeZ
	M6+Y20CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac4d-00000006bhE-29if;
	Mon, 07 Dec 2026 17:00:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac4c-00000006bg8-13dv
	for linux-snps-arc@lists.infradead.org;
	Mon, 07 Dec 2026 17:00:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F34D24474A;
	Mon,  7 Dec 2026 17:00:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1764C1F0093B;
	Mon,  7 Dec 2026 17:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662821;
	bh=8BgfmkK37lDWckzHfwem6vimHmIdtM2Su5Yb1vNQQKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KygKI+vL5tc7i3ZxuiUS/BQrUdA4bafUGjeQ4ZYNqNw++x60i0rvj0QJOoeLZSnso
	 FfphPOl39v/+u14HSI1Dq7fhAlcXip+gOwnmScf93SOwe/xieX5pHUWym6BLSbIS6A
	 8I2b/AETR2OS1djnnZd49PAq7WmLKsY4YuKzKOKJcp6BziVxW8SDKZC1lql4e//+Oy
	 rTYruCUW8VND7D+SoML4UxQQjLyaYaBEleLbAJPSY4w2Fkzhb3TrlwuayVXd2g1RuF
	 GdtQfXO8TbACyX1a1VSe5wdoT6vZcm37mt5PmyfTLKAQF8Gqj7rJn9Tzt1Rwr8kDuG
	 cUWMCfffwumSQ==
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
Subject: [PATCH 09/10] serial: arc_uart: Implement remove callback and clear membase on failure
Date: Mon,  7 Dec 2026 16:58:26 +0000
Message-ID: <20261207165913.619240-10-lee@kernel.org>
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

arc_platform_driver registers a UART port in arc_serial_probe() using
devm_platform_ioremap_resource(), but does not provide a .remove
callback and leaves port->membase populated if uart_add_one_port()
fails.  Unbinding the device or unloading the driver therefore leaves a
live tty port pointing at unmapped I/O memory and freed devres state.

Implement arc_serial_remove() to call uart_remove_one_port() and clear
port->membase, clear port->membase if uart_add_one_port() fails, and
require port->type != PORT_UNKNOWN in arc_serial_console_setup() so a
concurrent probe of another port cannot re-register the shared console
during teardown or before uart_configure_port() configures the port.

Fixes: 8ab5fc55d7f6 ("serial: arc_uart: fix of_iomap leak in `arc_serial_probe`")
Closes: https://sashiko.dev/#/bug/linux-7d7dec2a-1e35-4937-b0ff-4dbeeb3017fc
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/arc_uart.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/arc_uart.c b/drivers/tty/serial/arc_uart.c
index 3988e5958896..ca07c11844de 100644
--- a/drivers/tty/serial/arc_uart.c
+++ b/drivers/tty/serial/arc_uart.c
@@ -489,7 +489,7 @@ static int arc_serial_console_setup(struct console *co, char *options)
 	 * init yet. If so, defer the console setup to after the port.
 	 */
 	port = &arc_uart_ports[co->index].port;
-	if (!port->membase)
+	if (port->type == PORT_UNKNOWN || !port->membase)
 		return -ENODEV;
 
 	if (options)
@@ -570,7 +570,7 @@ static int arc_serial_probe(struct platform_device *pdev)
 	struct device_node *np = pdev->dev.of_node;
 	struct arc_uart_port *uart;
 	struct uart_port *port;
-	int dev_id;
+	int dev_id, ret;
 	u32 val;
 
 	/* no device tree device */
@@ -624,7 +624,21 @@ static int arc_serial_probe(struct platform_device *pdev)
 	 */
 	port->ignore_status_mask = 0;
 
-	return uart_add_one_port(&arc_uart_driver, &arc_uart_ports[dev_id].port);
+	platform_set_drvdata(pdev, port);
+
+	ret = uart_add_one_port(&arc_uart_driver, port);
+	if (ret)
+		port->membase = NULL;
+
+	return ret;
+}
+
+static void arc_serial_remove(struct platform_device *pdev)
+{
+	struct uart_port *port = platform_get_drvdata(pdev);
+
+	uart_remove_one_port(&arc_uart_driver, port);
+	port->membase = NULL;
 }
 
 static const struct of_device_id arc_uart_dt_ids[] = {
@@ -635,6 +649,7 @@ MODULE_DEVICE_TABLE(of, arc_uart_dt_ids);
 
 static struct platform_driver arc_platform_driver = {
 	.probe = arc_serial_probe,
+	.remove = arc_serial_remove,
 	.driver = {
 		.name = DRIVER_NAME,
 		.of_match_table  = arc_uart_dt_ids,
-- 
2.56.1.915.g69d5ec7298-goog


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
