; ============================================================================
; Function: sub_FFF5573B
; Address:  0xFFF5573B - 0xFFF5575A (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57FC0 (sub_FFF57EA9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF552A5 (sub_FFF552A5) [Code_Near_Call]
;   -> 0xFFF552EC (sub_FFF552EC) [Code_Near_Call]
; ============================================================================

sub_FFF5573B:
  ; XREF IN: 0xFFF57FC0(Code_Near_Call)
  FFF5573B  7EA6              push.l  r6
  FFF5573D  FB621AF20000      mov.l   #byte_F21A, r6  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55743  F56767            btst    #7, 67h[r6].b
  FFF55746  17                beq.s   loc_FFF5574D  ; XREF OUT: 0xFFF5574D:loc_FFF5574D
  FFF55747  395EFB            bsr.w   sub_FFF552A5  ; XREF OUT: 0xFFF552A5:sub_FFF552A5
  FFF5574A  F16F67            bclr    #7, 67h[r6].b
loc_FFF5574D:
  ; XREF IN: 0xFFF55746(Code_Near_Jump)
  FFF5574D  F56667            btst    #6, 67h[r6].b
  FFF55750  17                beq.s   loc_FFF55757  ; XREF OUT: 0xFFF55757:loc_FFF55757
  FFF55751  399BFB            bsr.w   sub_FFF552EC  ; XREF OUT: 0xFFF552EC:sub_FFF552EC
  FFF55754  F16E67            bclr    #6, 67h[r6].b
loc_FFF55757:
  ; XREF IN: 0xFFF55750(Code_Near_Jump)
  FFF55757  3F6601            rtsd    #4, r6-r6
