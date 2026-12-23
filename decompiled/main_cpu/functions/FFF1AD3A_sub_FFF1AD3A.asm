; ============================================================================
; Function: sub_FFF1AD3A
; Address:  0xFFF1AD3A - 0xFFF1AD69 (size=47 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF16CE4 (sub_FFF16C84) [Code_Near_Call]
;   <- 0xFFF4D9FD (sub_FFF4D9CC) [Code_Near_Call]
; ============================================================================

sub_FFF1AD3A:
  ; XREF IN: 0xFFF16CE4(Code_Near_Call), 0xFFF4D9FD(Code_Near_Call)
  FFF1AD3A  7EA6              push.l  r6
  FFF1AD3C  EF46              mov.l   r4, r6
  FFF1AD3E  5B24              movu.b  r2, r4
  FFF1AD40  5B35              movu.b  r3, r5
  FFF1AD42  6106              cmp     #0, r6
  FFF1AD44  2012              beq.b   loc_FFF1AD56  ; XREF OUT: 0xFFF1AD56:loc_FFF1AD56
  FFF1AD46  6211              add     #1, r1
  FFF1AD48  5B1F              movu.b  r1, r15
  FFF1AD4A  475F              cmp     r5, r15
  FFF1AD4C  2A06              bgt.b   loc_FFF1AD52  ; XREF OUT: 0xFFF1AD52:loc_FFF1AD52
  FFF1AD4E  474F              cmp     r4, r15
  FFF1AD50  2814              bge.b   loc_FFF1AD64  ; XREF OUT: 0xFFF1AD64:loc_FFF1AD64
loc_FFF1AD52:
  ; XREF IN: 0xFFF1AD4C(Code_Near_Jump)
  FFF1AD52  EF4F              mov.l   r4, r15
  FFF1AD54  2E10              bra.b   loc_FFF1AD64  ; XREF OUT: 0xFFF1AD64:loc_FFF1AD64
loc_FFF1AD56:
  ; XREF IN: 0xFFF1AD44(Code_Near_Jump)
  FFF1AD56  6011              sub     #1, r1
  FFF1AD58  5B1F              movu.b  r1, r15
  FFF1AD5A  474F              cmp     r4, r15
  FFF1AD5C  2906              blt.b   loc_FFF1AD62  ; XREF OUT: 0xFFF1AD62:loc_FFF1AD62
  FFF1AD5E  475F              cmp     r5, r15
  FFF1AD60  2B04              ble.b   loc_FFF1AD64  ; XREF OUT: 0xFFF1AD64:loc_FFF1AD64
loc_FFF1AD62:
  ; XREF IN: 0xFFF1AD5C(Code_Near_Jump)
  FFF1AD62  EF5F              mov.l   r5, r15
loc_FFF1AD64:
  ; XREF IN: 0xFFF1AD50(Code_Near_Jump), 0xFFF1AD54(Code_Near_Jump), 0xFFF1AD60(Code_Near_Jump)
  FFF1AD64  5BF1              movu.b  r15, r1
  FFF1AD66  3F6601            rtsd    #4, r6-r6
