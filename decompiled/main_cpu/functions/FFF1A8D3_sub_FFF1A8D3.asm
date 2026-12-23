; ============================================================================
; Function: sub_FFF1A8D3
; Address:  0xFFF1A8D3 - 0xFFF1A920 (size=77 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1A928 (sub_FFF1A920) [Code_Near_Call]
;   <- 0xFFF1A942 (sub_FFF1A938) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A581 (sub_FFF1A581) [Code_Near_Call]
;   -> 0xFFF1A58D (sub_FFF1A58D) [Code_Near_Call]
; ============================================================================

sub_FFF1A8D3:
  ; XREF IN: 0xFFF1A928(Code_Near_Call), 0xFFF1A942(Code_Near_Call)
  FFF1A8D3  6E69              pushm   r6-r9
  FFF1A8D5  5B27              movu.b  r2, r7
  FFF1A8D7  EF19              mov.l   r1, r9
  FFF1A8D9  EF71              mov.l   r7, r1
  FFF1A8DB  EF38              mov.l   r3, r8
  FFF1A8DD  39A4FC            bsr.w   sub_FFF1A581  ; XREF OUT: 0xFFF1A581:sub_FFF1A581
  FFF1A8E0  7546FF            mov.l   #-1, r6
  FFF1A8E3  6111              cmp     #1, r1
  FFF1A8E5  211D              bne.b   loc_FFF1A902  ; XREF OUT: 0xFFF1A902:loc_FFF1A902
  FFF1A8E7  EF71              mov.l   r7, r1
  FFF1A8E9  5B82              movu.b  r8, r2
  FFF1A8EB  39A2FC            bsr.w   sub_FFF1A58D  ; XREF OUT: 0xFFF1A58D:sub_FFF1A58D
  FFF1A8EE  6C17              shll    #1, r7
  FFF1A8F0  76015802          cmp     #258h, r1
  FFF1A8F4  FCDB58            scge.l  r5
  FFF1A8F7  FB32FCAFF9FF      mov.l   #unk_FFF9AFFC, r3  ; XREF OUT: 0xFFF9AFFC:unk_FFF9AFFC
  FFF1A8FD  4B57              add     r5, r7
  FFF1A8FF  FEC736            movu.b  [r7, r3], r6
loc_FFF1A902:
  ; XREF IN: 0xFFF1A8E5(Code_Near_Jump)
  FFF1A902  6601              mov.l   #0, r1
  FFF1A904  7556FF            cmp     #-1, r6
  FFF1A907  2016              beq.b   loc_FFF1A91D  ; XREF OUT: 0xFFF1A91D:loc_FFF1A91D
  FFF1A909  5B95              movu.b  r9, r5
  FFF1A90B  755512            cmp     #12h, r5
  FFF1A90E  FCDB58            scge.l  r5
  FFF1A911  6C25              shll    #2, r5
  FFF1A913  FB1251C10000      mov.l   #byte_C151, r1  ; XREF OUT: 0x0000C151:byte_C151
  FFF1A919  4B65              add     r6, r5
  FFF1A91B  4B51              add     r5, r1
loc_FFF1A91D:
  ; XREF IN: 0xFFF1A907(Code_Near_Jump)
  FFF1A91D  3F6904            rtsd    #10h, r6-r9
