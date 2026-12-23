; ============================================================================
; Function: sub_FFF3B12E
; Address:  0xFFF3B12E - 0xFFF3B164 (size=54 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6992A (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF69980 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF69991 (sub_FFF697B6) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF6B22F (sub_FFF6B22F) [Code_Near_Call]
;   -> 0xFFF6B488 (sub_FFF6B488) [Code_Near_Call]
;   -> 0xFFF6B46F (sub_FFF6B46F) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B12E:
  ; XREF IN: 0xFFF863B8(Data_Offset)
  FFF3B12E  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B134  5845              movu.b  [r4], r5
  FFF3B136  6105              cmp     #0, r5
  FFF3B138  1D                bne.s   loc_FFF3B13D  ; XREF OUT: 0xFFF3B13D:loc_FFF3B13D
  FFF3B139  05F60003          bsr.a   sub_FFF6B22F  ; XREF OUT: 0xFFF6B22F:sub_FFF6B22F
loc_FFF3B13D:
  ; XREF IN: 0xFFF3B138(Code_Near_Jump), 0xFFF6992A(Code_Near_Call), 0xFFF69980(Code_Near_Call), 0xFFF69991(Code_Near_Call)
  FFF3B13D  054B0303          bsr.a   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF3B141  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B147  D351              mov.w   r1, [r5]
  FFF3B149  05260303          bsr.a   sub_FFF6B46F  ; XREF OUT: 0xFFF6B46F:sub_FFF6B46F
  FFF3B14D  6101              cmp     #0, r1
  FFF3B14F  13                beq.s   loc_FFF3B152  ; XREF OUT: 0xFFF3B152:loc_FFF3B152
  FFF3B150  6011              sub     #1, r1
loc_FFF3B152:
  ; XREF IN: 0xFFF3B14F(Code_Near_Jump)
  FFF3B152  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B158  D341              mov.w   r1, [r4]
  FFF3B15A  6611              mov.l   #1, r1
  FFF3B15C  055107FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B160  048542FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
