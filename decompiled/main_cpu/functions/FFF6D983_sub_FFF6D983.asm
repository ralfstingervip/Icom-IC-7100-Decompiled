; ============================================================================
; Function: sub_FFF6D983
; Address:  0xFFF6D983 - 0xFFF6D9C0 (size=61 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF43E38 (sub_FFF43DFA) [Code_Near_Call]
;   <- 0xFFF43E60 (sub_FFF43DFA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4498E (sub_FFF4498E) [Code_Near_Call]
;   -> 0xFFF6DCEC (sub_FFF6DCEC) [Code_Near_Call]
; ============================================================================

sub_FFF6D983:
  ; XREF IN: 0xFFF43E38(Code_Near_Call), 0xFFF43E60(Code_Near_Call)
  FFF6D983  FB3243210100      mov.l   #byte_12143, r3  ; XREF OUT: 0x00012143:byte_12143
  FFF6D989  5835              movu.b  [r3], r5
  FFF6D98B  6105              cmp     #0, r5
  FFF6D98D  2132              bne.b   loc_FFF6D9BF  ; XREF OUT: 0xFFF6D9BF:loc_FFF6D9BF
  FFF6D98F  05FF6FFD          bsr.a   sub_FFF4498E  ; XREF OUT: 0xFFF4498E:sub_FFF4498E
  FFF6D993  6101              cmp     #0, r1
  FFF6D995  212A              bne.b   loc_FFF6D9BF  ; XREF OUT: 0xFFF6D9BF:loc_FFF6D9BF
  FFF6D997  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6D99D  5A453B01          movu.b  13Bh[r4], r5
  FFF6D9A1  6105              cmp     #0, r5
  FFF6D9A3  2013              beq.b   loc_FFF6D9B6  ; XREF OUT: 0xFFF6D9B6:loc_FFF6D9B6
  FFF6D9A5  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF6D9AB  5845              movu.b  [r4], r5
  FFF6D9AD  6145              cmp     #4, r5
  FFF6D9AF  14                beq.s   loc_FFF6D9B3  ; XREF OUT: 0xFFF6D9B3:loc_FFF6D9B3
  FFF6D9B0  6135              cmp     #3, r5
  FFF6D9B2  1C                bne.s   loc_FFF6D9B6  ; XREF OUT: 0xFFF6D9B6:loc_FFF6D9B6
loc_FFF6D9B3:
  ; XREF IN: 0xFFF6D9AF(Code_Near_Jump)
  FFF6D9B3  393903            bsr.w   sub_FFF6DCEC  ; XREF OUT: 0xFFF6DCEC:sub_FFF6DCEC
loc_FFF6D9B6:
  ; XREF IN: 0xFFF6D9A3(Code_Near_Jump), 0xFFF6D9B2(Code_Near_Jump)
  FFF6D9B6  FB3243210100      mov.l   #byte_12143, r3  ; XREF OUT: 0x00012143:byte_12143
  FFF6D9BC  F83402            mov.b   #2, [r3]
loc_FFF6D9BF:
  ; XREF IN: 0xFFF6D98D(Code_Near_Jump), 0xFFF6D995(Code_Near_Jump)
  FFF6D9BF  02                rts
