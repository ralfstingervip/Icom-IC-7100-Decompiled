; ============================================================================
; Function: sub_FFF0E98A
; Address:  0xFFF0E98A - 0xFFF0E9BD (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF27538 (sub_FFF27510) [Code_Near_Call]
; ============================================================================

sub_FFF0E98A:
  ; XREF IN: 0xFFF27538(Code_Near_Call)
  FFF0E98A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0E990  F5570E            btst    #7, 0Eh[r5].b
  FFF0E993  14                beq.s   loc_FFF0E997  ; XREF OUT: 0xFFF0E997:loc_FFF0E997
  FFF0E994  6685              mov.l   #8, r5
  FFF0E996  0B                bra.s   loc_FFF0E999  ; XREF OUT: 0xFFF0E999:loc_FFF0E999
loc_FFF0E997:
  ; XREF IN: 0xFFF0E993(Code_Near_Jump)
  FFF0E997  6625              mov.l   #2, r5
loc_FFF0E999:
  ; XREF IN: 0xFFF0E996(Code_Near_Jump)
  FFF0E999  FB32DC8C0000      mov.l   #byte_8CDC, r3  ; XREF OUT: 0x00008CDC:byte_8CDC
  FFF0E99F  5834              movu.b  [r3], r4
  FFF0E9A1  4354              sub     r5, r4
  FFF0E9A3  6214              add     #1, r4
  FFF0E9A5  CF41              mov.b   r4, r1
  FFF0E9A7  6101              cmp     #0, r1
  FFF0E9A9  2811              bge.b   loc_FFF0E9BA  ; XREF OUT: 0xFFF0E9BA:loc_FFF0E9BA
  FFF0E9AB  FB42DD8C0000      mov.l   #byte_8CDD, r4  ; XREF OUT: 0x00008CDD:byte_8CDD
  FFF0E9B1  5845              movu.b  [r4], r5
  FFF0E9B3  6281              add     #8, r1
  FFF0E9B5  6105              cmp     #0, r5
  FFF0E9B7  1B                bne.s   loc_FFF0E9BA  ; XREF OUT: 0xFFF0E9BA:loc_FFF0E9BA
  FFF0E9B8  6601              mov.l   #0, r1
loc_FFF0E9BA:
  ; XREF IN: 0xFFF0E9A9(Code_Near_Jump), 0xFFF0E9B7(Code_Near_Jump)
  FFF0E9BA  5B11              movu.b  r1, r1
  FFF0E9BC  02                rts
