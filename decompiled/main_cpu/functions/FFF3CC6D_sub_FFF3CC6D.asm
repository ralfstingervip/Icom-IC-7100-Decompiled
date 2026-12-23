; ============================================================================
; Function: sub_FFF3CC6D
; Address:  0xFFF3CC6D - 0xFFF3CC71 (size=70 bytes, chunks=2)
; Callers (5):
;   <- 0xFFF3CC73 (sub_FFF3CC71) [Code_Near_Jump]
;   <- 0xFFF3CC77 (sub_FFF3CC75) [Code_Near_Jump]
;   <- 0xFFF3CC7B (sub_FFF3CC79) [Code_Near_Jump]
;   <- 0xFFF3CC7F (sub_FFF3CC7D) [Code_Near_Jump]
;   <- 0xFFF3CC83 (sub_FFF3CC81) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF3CA04 (sub_FFF3CA04) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF3CC6D..0xFFF3CC71 ---
sub_FFF3CC6D:
  ; XREF IN: 0xFFF82310(Data_Offset), 0xFFF82330(Data_Offset)
  FFF3CC6D  6601              mov.l   #0, r1
  FFF3CC6F  2EBC              bra.b   loc_FFF3CC2B  ; XREF OUT: 0xFFF3CC2B:loc_FFF3CC2B
; --- Chunk 0xFFF3CC2B..0xFFF3CC6D ---
loc_FFF3CC2B:
  ; XREF IN: 0xFFF3CC6F(Code_Near_Jump), 0xFFF3CC73(Code_Near_Jump), 0xFFF3CC77(Code_Near_Jump), 0xFFF3CC7B(Code_Near_Jump), 0xFFF3CC7F(Code_Near_Jump), 0xFFF3CC83(Code_Near_Jump)
  FFF3CC2B  FBE220340000      mov.l   #byte_3420, r14  ; XREF OUT: 0x00003420:byte_3420
  FFF3CC31  5B11              movu.b  r1, r1
  FFF3CC33  FB22E7C20000      mov.l   #byte_C2E7, r2  ; XREF OUT: 0x0000C2E7:byte_C2E7
  FFF3CC39  FB32EEC20000      mov.l   #byte_C2EE, r3  ; XREF OUT: 0x0000C2EE:byte_C2EE
  FFF3CC3F  5CEF              movu.w  [r14], r15
  FFF3CC41  4B12              add     r1, r2
  FFF3CC43  4B13              add     r1, r3
  FFF3CC45  5824              movu.b  [r2], r4
  FFF3CC47  5835              movu.b  [r3], r5
  FFF3CC49  610F              cmp     #0, r15
  FFF3CC4B  12                beq.s   loc_FFF3CC55  ; XREF OUT: 0xFFF3CC55:loc_FFF3CC55
  FFF3CC4C  4754              cmp     r5, r4
  FFF3CC4E  290F              blt.b   loc_FFF3CC5D  ; XREF OUT: 0xFFF3CC5D:loc_FFF3CC5D
  FFF3CC50  6015              sub     #1, r5
  FFF3CC52  C325              mov.b   r5, [r2]
  FFF3CC54  09                bra.s   loc_FFF3CC5D  ; XREF OUT: 0xFFF3CC5D:loc_FFF3CC5D
loc_FFF3CC55:
  ; XREF IN: 0xFFF3CC4B(Code_Near_Jump)
  FFF3CC55  4754              cmp     r5, r4
  FFF3CC57  2906              blt.b   loc_FFF3CC5D  ; XREF OUT: 0xFFF3CC5D:loc_FFF3CC5D
  FFF3CC59  6214              add     #1, r4
  FFF3CC5B  C334              mov.b   r4, [r3]
loc_FFF3CC5D:
  ; XREF IN: 0xFFF3CC4E(Code_Near_Jump), 0xFFF3CC54(Code_Near_Jump), 0xFFF3CC57(Code_Near_Jump)
  FFF3CC5D  6141              cmp     #4, r1
  FFF3CC5F  2A05              bgt.b   loc_FFF3CC64  ; XREF OUT: 0xFFF3CC64:loc_FFF3CC64
  FFF3CC61  39A3FD            bsr.w   sub_FFF3CA04  ; XREF OUT: 0xFFF3CA04:sub_FFF3CA04
loc_FFF3CC64:
  ; XREF IN: 0xFFF3CC5F(Code_Near_Jump)
  FFF3CC64  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CC6A  F056              bset    #6, [r5].b
  FFF3CC6C  02                rts
