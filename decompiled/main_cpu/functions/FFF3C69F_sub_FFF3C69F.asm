; ============================================================================
; Function: sub_FFF3C69F
; Address:  0xFFF3C69F - 0xFFF3C6BF (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF3C69F:
  ; XREF IN: 0xFFF86B24(Data_Offset)
  FFF3C69F  6E67              pushm   r6-r7
  FFF3C6A1  EF17              mov.l   r1, r7
  FFF3C6A3  05076F00          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF3C6A7  6606              mov.l   #0, r6
  FFF3C6A9  6101              cmp     #0, r1
  FFF3C6AB  1A                bne.s   loc_FFF3C6B5  ; XREF OUT: 0xFFF3C6B5:loc_FFF3C6B5
  FFF3C6AC  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3C6B2  F457              btst    #7, [r5].b
  FFF3C6B4  16                beq.s   loc_FFF3C6BA  ; XREF OUT: 0xFFF3C6BA:loc_FFF3C6BA
loc_FFF3C6B5:
  ; XREF IN: 0xFFF3C6AB(Code_Near_Jump)
  FFF3C6B5  6616              mov.l   #1, r6
  FFF3C6B7  F87402            mov.b   #2, [r7]
loc_FFF3C6BA:
  ; XREF IN: 0xFFF3C6B4(Code_Near_Jump)
  FFF3C6BA  EF61              mov.l   r6, r1
  FFF3C6BC  3F6702            rtsd    #8, r6-r7
