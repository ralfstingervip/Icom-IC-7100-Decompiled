; ============================================================================
; Function: sub_FFF76D44
; Address:  0xFFF76D44 - 0xFFF76D76 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF786AA (sub_FFF78653) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF76D44:
  ; XREF IN: 0xFFF786AA(Code_Near_Call)
  FFF76D44  6E67              pushm   r6-r7
  FFF76D46  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76D4C  EC45              mov.l   [r4], r5
  FFF76D4E  EF17              mov.l   r1, r7
  FFF76D50  AADE              mov.l   2Ch[r5], r6
  FFF76D52  2E1D              bra.b   loc_FFF76D6F  ; XREF OUT: 0xFFF76D6F:loc_FFF76D6F
loc_FFF76D54:
  ; XREF IN: 0xFFF76D71(Code_Near_Jump)
  FFF76D54  A961              mov.l   10h[r6], r1
  FFF76D56  6101              cmp     #0, r1
  FFF76D58  2015              beq.b   loc_FFF76D6D  ; XREF OUT: 0xFFF76D6D:loc_FFF76D6D
  FFF76D5A  7501FF            cmp     #-1, r1
  FFF76D5D  2010              beq.b   loc_FFF76D6D  ; XREF OUT: 0xFFF76D6D:loc_FFF76D6D
  FFF76D5F  06851703          cmp     0Ch[r1].l, r7
  FFF76D63  1A                bne.s   loc_FFF76D6D  ; XREF OUT: 0xFFF76D6D:loc_FFF76D6D
  FFF76D64  6612              mov.l   #1, r2
  FFF76D66  39C208            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF76D69  F96604FF          mov.l   #-1, 10h[r6]
loc_FFF76D6D:
  ; XREF IN: 0xFFF76D58(Code_Near_Jump), 0xFFF76D5D(Code_Near_Jump), 0xFFF76D63(Code_Near_Jump)
  FFF76D6D  A96E              mov.l   14h[r6], r6
loc_FFF76D6F:
  ; XREF IN: 0xFFF76D52(Code_Near_Jump)
  FFF76D6F  6106              cmp     #0, r6
  FFF76D71  21E3              bne.b   loc_FFF76D54  ; XREF OUT: 0xFFF76D54:loc_FFF76D54
  FFF76D73  3F6702            rtsd    #8, r6-r7
