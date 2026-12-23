; ============================================================================
; Function: sub_FFF4E02F
; Address:  0xFFF4E02F - 0xFFF4E033 (size=60 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF2BC44 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DF0E (sub_FFF4DF0E) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4E02F..0xFFF4E033 ---
sub_FFF4E02F:
  ; XREF IN: 0xFFF2BC44(Code_Near_Call)
  FFF4E02F  5F11              movu.w  r1, r1
  FFF4E031  2EC6              bra.b   loc_FFF4DFF7  ; XREF OUT: 0xFFF4DFF7:loc_FFF4DFF7
; --- Chunk 0xFFF4DFF7..0xFFF4E02F ---
loc_FFF4DFF7:
  ; XREF IN: 0xFFF4E031(Code_Near_Jump)
  FFF4DFF7  6E69              pushm   r6-r9
  FFF4DFF9  EF18              mov.l   r1, r8
  FFF4DFFB  6649              mov.l   #4, r9
  FFF4DFFD  FB72FC080000      mov.l   #byte_8FC, r7  ; XREF OUT: 0x000008FC:byte_8FC
  FFF4E003  FB6204090000      mov.l   #byte_904, r6  ; XREF OUT: 0x00000904:byte_904
loc_FFF4E009:
  ; XREF IN: 0xFFF4E02A(Code_Near_Jump)
  FFF4E009  5F88              movu.w  r8, r8
  FFF4E00B  6168              cmp     #6, r8
  FFF4E00D  2308              bltu.b  loc_FFF4E015  ; XREF OUT: 0xFFF4E015:loc_FFF4E015
  FFF4E00F  F879FFFF          mov.w   #-1, [r7]
  FFF4E013  2E0E              bra.b   loc_FFF4E021  ; XREF OUT: 0xFFF4E021:loc_FFF4E021
loc_FFF4E015:
  ; XREF IN: 0xFFF4E00D(Code_Near_Jump)
  FFF4E015  D378              mov.w   r8, [r7]
  FFF4E017  6108              cmp     #0, r8
  FFF4E019  10                beq.s   loc_FFF4E021  ; XREF OUT: 0xFFF4E021:loc_FFF4E021
  FFF4E01A  EF61              mov.l   r6, r1
  FFF4E01C  5B82              movu.b  r8, r2
  FFF4E01E  39F0FE            bsr.w   sub_FFF4DF0E  ; XREF OUT: 0xFFF4DF0E:sub_FFF4DF0E
loc_FFF4E021:
  ; XREF IN: 0xFFF4E013(Code_Near_Jump), 0xFFF4E019(Code_Near_Jump)
  FFF4E021  6218              add     #1, r8
  FFF4E023  716614            add     #14h, r6, r6
  FFF4E026  6227              add     #2, r7
  FFF4E028  6019              sub     #1, r9
  FFF4E02A  21DF              bne.b   loc_FFF4E009  ; XREF OUT: 0xFFF4E009:loc_FFF4E009
  FFF4E02C  3F6904            rtsd    #10h, r6-r9
