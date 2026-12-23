; ============================================================================
; Function: sub_FFF5F78C
; Address:  0xFFF5F78C - 0xFFF5F8AB (size=287 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BE85 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF5F78C:
  ; XREF IN: 0xFFF1BE85(Code_Near_Call)
  FFF5F78C  6605              mov.l   #0, r5
  FFF5F78E  FB4206160100      mov.l   #byte_11606, r4  ; XREF OUT: 0x00011606:byte_11606
  FFF5F794  C345              mov.b   r5, [r4]
  FFF5F796  FB4207160100      mov.l   #byte_11607, r4  ; XREF OUT: 0x00011607:byte_11607
  FFF5F79C  C345              mov.b   r5, [r4]
  FFF5F79E  FB4224160100      mov.l   #byte_11624, r4  ; XREF OUT: 0x00011624:byte_11624
  FFF5F7A4  C345              mov.b   r5, [r4]
  FFF5F7A6  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5F7AC  C345              mov.b   r5, [r4]
  FFF5F7AE  FB4220140000      mov.l   #byte_1420, r4  ; XREF OUT: 0x00001420:byte_1420
  FFF5F7B4  E345              mov.l   r5, [r4]
  FFF5F7B6  FB4224140000      mov.l   #byte_1424, r4  ; XREF OUT: 0x00001424:byte_1424
  FFF5F7BC  E345              mov.l   r5, [r4]
  FFF5F7BE  FB42A0140000      mov.l   #byte_14A0, r4  ; XREF OUT: 0x000014A0:byte_14A0
  FFF5F7C4  F846FF            mov.l   #-1, [r4]
  FFF5F7C7  FB428B160100      mov.l   #byte_1168B, r4  ; XREF OUT: 0x0001168B:byte_1168B
  FFF5F7CD  C345              mov.b   r5, [r4]
  FFF5F7CF  FB4230140000      mov.l   #byte_1430, r4  ; XREF OUT: 0x00001430:byte_1430
  FFF5F7D5  E345              mov.l   r5, [r4]
  FFF5F7D7  FB4234140000      mov.l   #byte_1434, r4  ; XREF OUT: 0x00001434:byte_1434
  FFF5F7DD  E345              mov.l   r5, [r4]
  FFF5F7DF  FB4238140000      mov.l   #byte_1438, r4  ; XREF OUT: 0x00001438:byte_1438
  FFF5F7E5  E345              mov.l   r5, [r4]
  FFF5F7E7  FB423C140000      mov.l   #byte_143C, r4  ; XREF OUT: 0x0000143C:byte_143C
  FFF5F7ED  E345              mov.l   r5, [r4]
  FFF5F7EF  FB46FF            mov.l   #-1, r4
  FFF5F7F2  FB52F83C0007      mov.l   #7003CF8h, r5
  FFF5F7F8  FB22BC140000      mov.l   #byte_14BC, r2  ; XREF OUT: 0x000014BC:byte_14BC
  FFF5F7FE  E354              mov.l   r4, [r5]
  FFF5F800  F82600            mov.l   #0, [r2]
  FFF5F803  FB5EFFFF00        mov.l   #byte_FFFF, r5  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF5F808  FB223A690000      mov.l   #byte_693A, r2  ; XREF OUT: 0x0000693A:byte_693A
  FFF5F80E  D325              mov.w   r5, [r2]
  FFF5F810  FB223C690000      mov.l   #byte_693C, r2  ; XREF OUT: 0x0000693C:byte_693C
  FFF5F816  D325              mov.w   r5, [r2]
  FFF5F818  FB2288160100      mov.l   #byte_11688, r2  ; XREF OUT: 0x00011688:byte_11688
  FFF5F81E  F82400            mov.b   #0, [r2]
  FFF5F821  FB2289160100      mov.l   #byte_11689, r2  ; XREF OUT: 0x00011689:byte_11689
  FFF5F827  F82401            mov.b   #1, [r2]
  FFF5F82A  6605              mov.l   #0, r5
  FFF5F82C  FB22C4140000      mov.l   #byte_14C4, r2  ; XREF OUT: 0x000014C4:byte_14C4
  FFF5F832  E325              mov.l   r5, [r2]
  FFF5F834  FB22C8140000      mov.l   #byte_14C8, r2  ; XREF OUT: 0x000014C8:byte_14C8
  FFF5F83A  E325              mov.l   r5, [r2]
  FFF5F83C  FB2208160100      mov.l   #byte_11608, r2  ; XREF OUT: 0x00011608:byte_11608
  FFF5F842  C325              mov.b   r5, [r2]
  FFF5F844  FB5209160100      mov.l   #byte_11609, r5  ; XREF OUT: 0x00011609:byte_11609
  FFF5F84A  F85400            mov.b   #0, [r5]
  FFF5F84D  6605              mov.l   #0, r5
  FFF5F84F  FB221D160100      mov.l   #byte_1161D, r2  ; XREF OUT: 0x0001161D:byte_1161D
  FFF5F855  C325              mov.b   r5, [r2]
  FFF5F857  FB221E160100      mov.l   #byte_1161E, r2  ; XREF OUT: 0x0001161E:byte_1161E
  FFF5F85D  C325              mov.b   r5, [r2]
  FFF5F85F  FB221F160100      mov.l   #byte_1161F, r2  ; XREF OUT: 0x0001161F:byte_1161F
  FFF5F865  C325              mov.b   r5, [r2]
  FFF5F867  FB2220160100      mov.l   #byte_11620, r2  ; XREF OUT: 0x00011620:byte_11620
  FFF5F86D  C325              mov.b   r5, [r2]
  FFF5F86F  FB22C0140000      mov.l   #byte_14C0, r2  ; XREF OUT: 0x000014C0:byte_14C0
  FFF5F875  E325              mov.l   r5, [r2]
  FFF5F877  FB52403D0007      mov.l   #7003D40h, r5
  FFF5F87D  E354              mov.l   r4, [r5]
  FFF5F87F  FB52883D0007      mov.l   #7003D88h, r5
  FFF5F885  E354              mov.l   r4, [r5]
  FFF5F887  FB52D03D0007      mov.l   #7003DD0h, r5
  FFF5F88D  FB12F03C0007      mov.l   #7003CF0h, r1
  FFF5F893  E354              mov.l   r4, [r5]
  FFF5F895  FB52183E0007      mov.l   #7003E18h, r5
  FFF5F89B  E314              mov.l   r4, [r1]
  FFF5F89D  A494              mov.l   r4, 48h[r1]
  FFF5F89F  E71424            mov.l   r4, 90h[r1]
  FFF5F8A2  E71436            mov.l   r4, 0D8h[r1]
  FFF5F8A5  E71448            mov.l   r4, 120h[r1]
  FFF5F8A8  E354              mov.l   r4, [r5]
  FFF5F8AA  02                rts
