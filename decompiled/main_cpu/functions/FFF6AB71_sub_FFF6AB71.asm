; ============================================================================
; Function: sub_FFF6AB71
; Address:  0xFFF6AB71 - 0xFFF6ABA6 (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37C78 (sub_FFF37C69) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
; ============================================================================

sub_FFF6AB71:
  ; XREF IN: 0xFFF37C78(Code_Near_Call), 0xFFF7FBB0(Data_Offset)
  FFF6AB71  7EA6              push.l  r6
  FFF6AB73  F81402            mov.b   #2, [r1]
  FFF6AB76  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6AB7C  5845              movu.b  [r4], r5
  FFF6AB7E  EF16              mov.l   r1, r6
  FFF6AB80  6105              cmp     #0, r5
  FFF6AB82  211C              bne.b   loc_FFF6AB9E  ; XREF OUT: 0xFFF6AB9E:loc_FFF6AB9E
  FFF6AB84  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6AB8A  5A453001          movu.b  130h[r4], r5
  FFF6AB8E  6105              cmp     #0, r5
  FFF6AB90  210E              bne.b   loc_FFF6AB9E  ; XREF OUT: 0xFFF6AB9E:loc_FFF6AB9E
  FFF6AB92  66E1              mov.l   #0Eh, r1
  FFF6AB94  392C08            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6AB97  6101              cmp     #0, r1
  FFF6AB99  18                bne.s   loc_FFF6ABA1  ; XREF OUT: 0xFFF6ABA1:loc_FFF6ABA1
  FFF6AB9A  F86403            mov.b   #3, [r6]
  FFF6AB9D  0C                bra.s   loc_FFF6ABA1  ; XREF OUT: 0xFFF6ABA1:loc_FFF6ABA1
loc_FFF6AB9E:
  ; XREF IN: 0xFFF6AB82(Code_Near_Jump), 0xFFF6AB90(Code_Near_Jump)
  FFF6AB9E  F86404            mov.b   #4, [r6]
loc_FFF6ABA1:
  ; XREF IN: 0xFFF6AB99(Code_Near_Jump), 0xFFF6AB9D(Code_Near_Jump)
  FFF6ABA1  6601              mov.l   #0, r1
  FFF6ABA3  3F6601            rtsd    #4, r6-r6
