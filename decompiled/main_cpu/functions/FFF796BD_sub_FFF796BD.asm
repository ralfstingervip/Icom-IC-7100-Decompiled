; ============================================================================
; Function: sub_FFF796BD
; Address:  0xFFF796BD - 0xFFF796FC (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60E9A (sub_FFF60E76) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF77FA9 (sub_FFF77FA9) [Code_Near_Call]
;   -> 0xFFF794EF (sub_FFF794EF) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF796BD:
  ; XREF IN: 0xFFF60E9A(Code_Near_Call)
  FFF796BD  6E68              pushm   r6-r8
  FFF796BF  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF796C5  EF28              mov.l   r2, r8
  FFF796C7  EC57              mov.l   [r5], r7
  FFF796C9  3938E7            bsr.w   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF796CC  711600            add     #0, r1, r6
  FFF796CF  2928              blt.b   loc_FFF796F7  ; XREF OUT: 0xFFF796F7:loc_FFF796F7
  FFF796D1  EC71              mov.l   [r7], r1
  FFF796D3  05620E00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF796D7  6601              mov.l   #0, r1
  FFF796D9  398FE9            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF796DC  A8F9              mov.l   0Ch[r7], r1
  FFF796DE  EF62              mov.l   r6, r2
  FFF796E0  39C9E8            bsr.w   sub_FFF77FA9  ; XREF OUT: 0xFFF77FA9:sub_FFF77FA9
  FFF796E3  FB6AFAB9          mov.l   #-4606h, r6
  FFF796E7  6101              cmp     #0, r1
  FFF796E9  10                beq.s   loc_FFF796F1  ; XREF OUT: 0xFFF796F1:loc_FFF796F1
  FFF796EA  EF82              mov.l   r8, r2
  FFF796EC  3903FE            bsr.w   sub_FFF794EF  ; XREF OUT: 0xFFF794EF:sub_FFF794EF
  FFF796EF  EF16              mov.l   r1, r6
loc_FFF796F1:
  ; XREF IN: 0xFFF796E9(Code_Near_Jump)
  FFF796F1  EC71              mov.l   [r7], r1
  FFF796F3  05580E00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
loc_FFF796F7:
  ; XREF IN: 0xFFF796CF(Code_Near_Jump)
  FFF796F7  EF61              mov.l   r6, r1
  FFF796F9  3F6803            rtsd    #0Ch, r6-r8
