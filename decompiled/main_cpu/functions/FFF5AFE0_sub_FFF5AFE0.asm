; ============================================================================
; Function: sub_FFF5AFE0
; Address:  0xFFF5AFE0 - 0xFFF5B00E (size=46 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF547D3 (sub_FFF54755) [Code_Near_Call]
;   <- 0xFFF547FA (sub_FFF54755) [Code_Near_Call]
;   <- 0xFFF548C5 (sub_FFF5484A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5B1A0 (sub_FFF5B1A0) [Code_Near_Call]
; ============================================================================

sub_FFF5AFE0:
  ; XREF IN: 0xFFF547D3(Code_Near_Call), 0xFFF547FA(Code_Near_Call), 0xFFF548C5(Code_Near_Call)
  FFF5AFE0  7EA6              push.l  r6
  FFF5AFE2  B506              movu.b  arg_C[sp], r6
  FFF5AFE4  6040              sub     #4, sp
  FFF5AFE6  C306              mov.b   r6, 4+var_4[sp]
  FFF5AFE8  39B801            bsr.w   sub_FFF5B1A0  ; XREF OUT: 0xFFF5B1A0:sub_FFF5B1A0
  FFF5AFEB  6240              add     #4, sp
  FFF5AFED  FB3288120000      mov.l   #byte_1288, r3  ; XREF OUT: 0x00001288:byte_1288
  FFF5AFF3  6106              cmp     #0, r6
  FFF5AFF5  12                beq.s   loc_FFF5AFFF  ; XREF OUT: 0xFFF5AFFF:loc_FFF5AFFF
  FFF5AFF6  B8B4              movu.w  4[r3], r4
  FFF5AFF8  A905              mov.l   arg_8[sp], r5
  FFF5AFFA  D354              mov.w   r4, [r5]
  FFF5AFFC  3F6601            rtsd    #4, r6-r6
loc_FFF5AFFF:
  ; XREF IN: 0xFFF5AFF5(Code_Near_Jump)
  FFF5AFFF  EC34              mov.l   [r3], r4
  FFF5B001  A885              mov.l   arg_0[sp], r5
  FFF5B003  E354              mov.l   r4, [r5]
  FFF5B005  B1B4              movu.b  6[r3], r4
  FFF5B007  A88D              mov.l   arg_4[sp], r5
  FFF5B009  C354              mov.b   r4, [r5]
  FFF5B00B  3F6601            rtsd    #4, r6-r6
