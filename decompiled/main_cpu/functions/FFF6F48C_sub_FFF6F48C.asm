; ============================================================================
; Function: sub_FFF6F48C
; Address:  0xFFF6F48C - 0xFFF6F4C3 (size=55 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF441BC (sub_FFF44187) [Code_Near_Call]
;   <- 0xFFF441D3 (sub_FFF44187) [Code_Near_Call]
;   <- 0xFFF442B8 (sub_FFF44226) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6F470 (sub_FFF6F470) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
; ============================================================================

sub_FFF6F48C:
  ; XREF IN: 0xFFF441BC(Code_Near_Call), 0xFFF441D3(Code_Near_Call), 0xFFF442B8(Code_Near_Call)
  FFF6F48C  FB3284270100      mov.l   #byte_12784, r3  ; XREF OUT: 0x00012784:byte_12784
  FFF6F492  5835              movu.b  [r3], r5
  FFF6F494  6145              cmp     #4, r5
  FFF6F496  15                beq.s   loc_FFF6F49B  ; XREF OUT: 0xFFF6F49B:loc_FFF6F49B
  FFF6F497  6155              cmp     #5, r5
  FFF6F499  211A              bne.b   loc_FFF6F4B3  ; XREF OUT: 0xFFF6F4B3:loc_FFF6F4B3
loc_FFF6F49B:
  ; XREF IN: 0xFFF6F496(Code_Near_Jump)
  FFF6F49B  FB4295270100      mov.l   #byte_12795, r4  ; XREF OUT: 0x00012795:byte_12795
  FFF6F4A1  5845              movu.b  [r4], r5
  FFF6F4A3  6105              cmp     #0, r5
  FFF6F4A5  200E              beq.b   loc_FFF6F4B3  ; XREF OUT: 0xFFF6F4B3:loc_FFF6F4B3
  FFF6F4A7  39C9FF            bsr.w   sub_FFF6F470  ; XREF OUT: 0xFFF6F470:sub_FFF6F470
  FFF6F4AA  FB3284270100      mov.l   #byte_12784, r3  ; XREF OUT: 0x00012784:byte_12784
  FFF6F4B0  F83402            mov.b   #2, [r3]
loc_FFF6F4B3:
  ; XREF IN: 0xFFF6F499(Code_Near_Jump), 0xFFF6F4A5(Code_Near_Jump)
  FFF6F4B3  052379FC          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF6F4B7  FB4295270100      mov.l   #byte_12795, r4  ; XREF OUT: 0x00012795:byte_12795
  FFF6F4BD  6101              cmp     #0, r1
  FFF6F4BF  FCD040            sceq.b  [r4]
  FFF6F4C2  02                rts
