; ============================================================================
; Function: sub_FFF0F33C
; Address:  0xFFF0F33C - 0xFFF0F37D (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6FFD2 (sub_FFF6FF7F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0EF02 (sub_FFF0EF02) [Code_Near_Call]
; ============================================================================

sub_FFF0F33C:
  ; XREF IN: 0xFFF6FFD2(Code_Near_Call)
  FFF0F33C  7EA6              push.l  r6
  FFF0F33E  39C4FB            bsr.w   sub_FFF0EF02  ; XREF OUT: 0xFFF0EF02:sub_FFF0EF02
  FFF0F341  6606              mov.l   #0, r6
  FFF0F343  755112            cmp     #12h, r1
  FFF0F346  2132              bne.b   loc_FFF0F378  ; XREF OUT: 0xFFF0F378:loc_FFF0F378
  FFF0F348  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0F34E  F457              btst    #7, [r5].b
  FFF0F350  2128              bne.b   loc_FFF0F378  ; XREF OUT: 0xFFF0F378:loc_FFF0F378
  FFF0F352  FB32EAD50000      mov.l   #byte_D5EA, r3  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0F358  B234              movu.b  8[r3], r4
  FFF0F35A  EF45              mov.l   r4, r5
  FFF0F35C  64F5              and     #0Fh, r5
  FFF0F35E  6145              cmp     #4, r5
  FFF0F360  2016              beq.b   loc_FFF0F376  ; XREF OUT: 0xFFF0F376:loc_FFF0F376
  FFF0F362  64F4              and     #0Fh, r4
  FFF0F364  6154              cmp     #5, r4
  FFF0F366  2010              beq.b   loc_FFF0F376  ; XREF OUT: 0xFFF0F376:loc_FFF0F376
  FFF0F368  B3BC              movu.b  0Fh[r3], r4
  FFF0F36A  EF45              mov.l   r4, r5
  FFF0F36C  64F5              and     #0Fh, r5
  FFF0F36E  6145              cmp     #4, r5
  FFF0F370  16                beq.s   loc_FFF0F376  ; XREF OUT: 0xFFF0F376:loc_FFF0F376
  FFF0F371  64F4              and     #0Fh, r4
  FFF0F373  6154              cmp     #5, r4
  FFF0F375  1B                bne.s   loc_FFF0F378  ; XREF OUT: 0xFFF0F378:loc_FFF0F378
loc_FFF0F376:
  ; XREF IN: 0xFFF0F360(Code_Near_Jump), 0xFFF0F366(Code_Near_Jump), 0xFFF0F370(Code_Near_Jump)
  FFF0F376  6616              mov.l   #1, r6
loc_FFF0F378:
  ; XREF IN: 0xFFF0F346(Code_Near_Jump), 0xFFF0F350(Code_Near_Jump), 0xFFF0F375(Code_Near_Jump)
  FFF0F378  EF61              mov.l   r6, r1
  FFF0F37A  3F6601            rtsd    #4, r6-r6
