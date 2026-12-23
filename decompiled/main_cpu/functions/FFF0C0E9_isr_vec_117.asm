; ============================================================================
; Function: isr_vec_117
; Address:  0xFFF0C0E9 - 0xFFF0C168 (size=127 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF001D4 (non-func) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF06DD6 (sub_FFF06DD6) [Code_Near_Call]
; ============================================================================

isr_vec_117:
  ; XREF IN: 0xFFF001D4(Code_Near_Jump)
  FFF0C0E9  FB1E007008        mov.l   #ICU_IR_BASE, r1  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0C0EE  5E159C08          movu.w  1138h[r1], r5
  FFF0C0F2  FB423B8A0000      mov.l   #byte_8A3B, r4  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0C0F8  72557001          add     #170h, r5, r5
  FFF0C0FC  DB159C08          mov.w   r5, 1138h[r1]
  FFF0C100  F11875            bclr    #0, 75h[r1].b
  FFF0C103  F445              btst    #5, [r4].b
  FFF0C105  2158              bne.b   loc_FFF0C15D  ; XREF OUT: 0xFFF0C15D:loc_FFF0C15D
  FFF0C107  FB5E01C008        mov.l   #byte_8C001, r5  ; XREF OUT: 0x0008C001:byte_8C001
  FFF0C10C  F55240            btst    #2, 40h[r5].b
  FFF0C10F  203B              beq.b   loc_FFF0C14A  ; XREF OUT: 0xFFF0C14A:loc_FFF0C14A
  FFF0C111  FB42428A0000      mov.l   #byte_8A42, r4  ; XREF OUT: 0x00008A42:byte_8A42
  FFF0C117  5845              movu.b  [r4], r5
  FFF0C119  6642              mov.l   #4, r2
  FFF0C11B  6105              cmp     #0, r5
  FFF0C11D  2014              beq.b   loc_FFF0C131  ; XREF OUT: 0xFFF0C131:loc_FFF0C131
  FFF0C11F  6632              mov.l   #3, r2
  FFF0C121  6115              cmp     #1, r5
  FFF0C123  200E              beq.b   loc_FFF0C131  ; XREF OUT: 0xFFF0C131:loc_FFF0C131
  FFF0C125  6622              mov.l   #2, r2
  FFF0C127  6145              cmp     #4, r5
  FFF0C129  2B08              ble.b   loc_FFF0C131  ; XREF OUT: 0xFFF0C131:loc_FFF0C131
  FFF0C12B  755510            cmp     #10h, r5
  FFF0C12E  FCDB2B            scle.l  r2
loc_FFF0C131:
  ; XREF IN: 0xFFF0C11D(Code_Near_Jump), 0xFFF0C123(Code_Near_Jump), 0xFFF0C129(Code_Near_Jump)
  FFF0C131  FB42388A0000      mov.l   #byte_8A38, r4  ; XREF OUT: 0x00008A38:byte_8A38
  FFF0C137  4442              cmp     [r4], r2
  FFF0C139  2024              beq.b   loc_FFF0C15D  ; XREF OUT: 0xFFF0C15D:loc_FFF0C15D
  FFF0C13B  C342              mov.b   r2, [r4]
  FFF0C13D  3999AC            bsr.w   sub_FFF06DD6  ; XREF OUT: 0xFFF06DD6:sub_FFF06DD6
  FFF0C140  FB423B8A0000      mov.l   #byte_8A3B, r4  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0C146  F049              bclr    #1, [r4].b
  FFF0C148  2E15              bra.b   loc_FFF0C15D  ; XREF OUT: 0xFFF0C15D:loc_FFF0C15D
loc_FFF0C14A:
  ; XREF IN: 0xFFF0C10F(Code_Near_Jump)
  FFF0C14A  FB42428A0000      mov.l   #byte_8A42, r4  ; XREF OUT: 0x00008A42:byte_8A42
  FFF0C150  5845              movu.b  [r4], r5
  FFF0C152  6215              add     #1, r5
  FFF0C154  C345              mov.b   r5, [r4]
  FFF0C156  5B55              movu.b  r5, r5
  FFF0C158  755540            cmp     #40h, r5 ; '@'
  FFF0C15B  2B0C              ble.b   loc_FFF0C167  ; XREF OUT: 0xFFF0C167:loc_FFF0C167
loc_FFF0C15D:
  ; XREF IN: 0xFFF0C105(Code_Near_Jump), 0xFFF0C139(Code_Near_Jump), 0xFFF0C148(Code_Near_Jump)
  FFF0C15D  FB1E007008        mov.l   #ICU_IR_BASE, r1  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0C162  F21D0E02          bclr    #5, 20Eh[r1].b
  FFF0C166  02                rts
loc_FFF0C167:
  ; XREF IN: 0xFFF0C15B(Code_Near_Jump)
  FFF0C167  02                rts
