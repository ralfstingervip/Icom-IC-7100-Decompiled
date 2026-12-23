; ============================================================================
; Function: sub_FFF3F4D5
; Address:  0xFFF3F4D5 - 0xFFF3F4EB (size=22 bytes, chunks=1)
; Callers (29):
;   <- 0xFFF0BC95 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0BCCA (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0E661 (sub_FFF0E62F) [Code_Near_Call]
;   <- 0xFFF21CB9 (sub_FFF21C64) [Code_Near_Call]
;   <- 0xFFF224F3 (sub_FFF223EC) [Code_Near_Call]
;   <- 0xFFF22DB9 (sub_FFF22E6C) [Code_Near_Call]
;   <- 0xFFF23928 (sub_FFF23913) [Code_Near_Call]
;   <- 0xFFF29A11 (sub_FFF299ED) [Code_Near_Call]
;   <- 0xFFF29AAE (sub_FFF29A8D) [Code_Near_Call]
;   <- 0xFFF2ABE3 (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2B1AA (sub_FFF2B194) [Code_Near_Call]
;   <- 0xFFF2CFF3 (sub_FFF2CF83) [Code_Near_Call]
;   <- 0xFFF35AE0 (sub_FFF35ACD) [Code_Near_Call]
;   <- 0xFFF3E982 (sub_FFF3E959) [Code_Near_Call]
;   <- 0xFFF3E990 (sub_FFF3E959) [Code_Near_Call]
;   <- 0xFFF3E9E2 (sub_FFF3E9C7) [Code_Near_Call]
;   <- 0xFFF3E9F0 (sub_FFF3E9C7) [Code_Near_Call]
;   <- 0xFFF3EA55 (sub_FFF3EA31) [Code_Near_Call]
;   <- 0xFFF3EE0E (sub_FFF3EDF6) [Code_Near_Call]
;   <- 0xFFF3EE7F (sub_FFF3EDF6) [Code_Near_Call]
;   <- 0xFFF3EE8C (sub_FFF3EDF6) [Code_Near_Call]
;   <- 0xFFF3F19E (sub_FFF3F175) [Code_Near_Call]
;   <- 0xFFF3F7F4 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF3F802 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF3F857 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF3F865 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF3FD69 (sub_FFF3FD54) [Code_Near_Call]
;   <- 0xFFF3FD95 (sub_FFF3FD80) [Code_Near_Call]
;   <- 0xFFF413E8 (sub_FFF41339) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3F4A2 (sub_FFF3F4A2) [Code_Near_Call]
; ============================================================================

sub_FFF3F4D5:
  ; XREF IN: 0xFFF0BC95(Code_Near_Call), 0xFFF0BCCA(Code_Near_Call), 0xFFF0E661(Code_Near_Call), 0xFFF21CB9(Code_Near_Call), 0xFFF224F3(Code_Near_Call), 0xFFF22DB9(Code_Near_Call), 0xFFF23928(Code_Near_Call), 0xFFF29A11(Code_Near_Call), ... (+21)
  FFF3F4D5  39CDFF            bsr.w   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF3F4D8  755116            cmp     #16h, r1
  FFF3F4DB  2B0D              ble.b   loc_FFF3F4E8  ; XREF OUT: 0xFFF3F4E8:loc_FFF3F4E8
  FFF3F4DD  75511B            cmp     #1Bh, r1
  FFF3F4E0  2A05              bgt.b   loc_FFF3F4E5  ; XREF OUT: 0xFFF3F4E5:loc_FFF3F4E5
  FFF3F4E2  6611              mov.l   #1, r1
  FFF3F4E4  02                rts
loc_FFF3F4E5:
  ; XREF IN: 0xFFF3F4E0(Code_Near_Jump)
  FFF3F4E5  6621              mov.l   #2, r1
  FFF3F4E7  02                rts
loc_FFF3F4E8:
  ; XREF IN: 0xFFF3F4DB(Code_Near_Jump)
  FFF3F4E8  6601              mov.l   #0, r1
  FFF3F4EA  02                rts
