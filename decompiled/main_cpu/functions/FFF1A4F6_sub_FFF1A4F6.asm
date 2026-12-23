; ============================================================================
; Function: sub_FFF1A4F6
; Address:  0xFFF1A4F6 - 0xFFF1A530 (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF398B9 (isr_vec_128) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A4ED (sub_FFF1A4ED) [Code_Near_Call]
;   -> 0xFFF1A4C1 (sub_FFF1A4C1) [Code_Near_Call]
; ============================================================================

sub_FFF1A4F6:
  ; XREF IN: 0xFFF398B9(Code_Near_Call)
  FFF1A4F6  7EA6              push.l  r6
  FFF1A4F8  EF16              mov.l   r1, r6
  FFF1A4FA  39F3FF            bsr.w   sub_FFF1A4ED  ; XREF OUT: 0xFFF1A4ED:sub_FFF1A4ED
  FFF1A4FD  6111              cmp     #1, r1
  FFF1A4FF  212E              bne.b   loc_FFF1A52D  ; XREF OUT: 0xFFF1A52D:loc_FFF1A52D
  FFF1A501  FB42102E0000      mov.l   #byte_2E10, r4  ; XREF OUT: 0x00002E10:byte_2E10
  FFF1A507  5E450101          movu.w  202h[r4], r5
  FFF1A50B  FB42112E0000      mov.l   #byte_2E11, r4  ; XREF OUT: 0x00002E11:byte_2E11
  FFF1A511  FE0546            mov.b   r6, [r5, r4]
  FFF1A514  6215              add     #1, r5
  FFF1A516  FB42102E0000      mov.l   #byte_2E10, r4  ; XREF OUT: 0x00002E10:byte_2E10
  FFF1A51C  DB450101          mov.w   r5, 202h[r4]
  FFF1A520  5F55              movu.w  r5, r5
  FFF1A522  76050002          cmp     #200h, r5
  FFF1A526  2307              bltu.b  loc_FFF1A52D  ; XREF OUT: 0xFFF1A52D:loc_FFF1A52D
  FFF1A528  6621              mov.l   #2, r1
  FFF1A52A  3997FF            bsr.w   sub_FFF1A4C1  ; XREF OUT: 0xFFF1A4C1:sub_FFF1A4C1
loc_FFF1A52D:
  ; XREF IN: 0xFFF1A4FF(Code_Near_Jump), 0xFFF1A526(Code_Near_Jump)
  FFF1A52D  3F6601            rtsd    #4, r6-r6
