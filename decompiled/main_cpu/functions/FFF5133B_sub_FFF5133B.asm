; ============================================================================
; Function: sub_FFF5133B
; Address:  0xFFF5133B - 0xFFF51355 (size=132 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF38A9A (sub_FFF38A96) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1733D (sub_FFF1733D) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF5133B..0xFFF51355 ---
sub_FFF5133B:
  ; XREF IN: 0xFFF38A9A(Code_Near_Call)
  FFF5133B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF51341  B94D              movu.w  0Ah[r4], r5
  FFF51343  7555B2            cmp     #-4Eh, r5
  FFF51346  1C                bne.s   loc_FFF5134A  ; XREF OUT: 0xFFF5134A:loc_FFF5134A
  FFF51347  6611              mov.l   #1, r1
  FFF51349  0F                bra.s   loc_FFF51350  ; XREF OUT: 0xFFF51350:loc_FFF51350
loc_FFF5134A:
  ; XREF IN: 0xFFF51346(Code_Near_Jump)
  FFF5134A  7555B3            cmp     #-4Dh, r5
  FFF5134D  1F                bne.s   loc_FFF51354  ; XREF OUT: 0xFFF51354:loc_FFF51354
  FFF5134E  6601              mov.l   #0, r1
loc_FFF51350:
  ; XREF IN: 0xFFF51349(Code_Near_Jump)
  FFF51350  04A059FC          bra.a   loc_FFF16CF0  ; XREF OUT: 0xFFF16CF0:loc_FFF16CF0
loc_FFF51354:
  ; XREF IN: 0xFFF5134D(Code_Near_Jump)
  FFF51354  02                rts
; --- Chunk 0xFFF16CF0..0xFFF16D5A ---
loc_FFF16CF0:
  ; XREF IN: 0xFFF51350(Code_Near_Jump)
  FFF16CF0  7EA6              push.l  r6
  FFF16CF2  FB624C060000      mov.l   #byte_64C, r6  ; XREF OUT: 0x0000064C:byte_64C
  FFF16CF8  B16D              movu.b  5[r6], r5
  FFF16CFA  6155              cmp     #5, r5
  FFF16CFC  245B              bgtu.b  loc_FFF16D57  ; XREF OUT: 0xFFF16D57:loc_FFF16D57
  FFF16CFE  B0E4              movu.b  2[r6], r4
  FFF16D00  5865              movu.b  [r6], r5
  FFF16D02  6104              cmp     #0, r4
  FFF16D04  1C                bne.s   loc_FFF16D08  ; XREF OUT: 0xFFF16D08:loc_FFF16D08
  FFF16D05  3C6201            mov.b   #1, 2[r6]
loc_FFF16D08:
  ; XREF IN: 0xFFF16D04(Code_Near_Jump)
  FFF16D08  5B11              movu.b  r1, r1
  FFF16D0A  6101              cmp     #0, r1
  FFF16D0C  201E              beq.b   loc_FFF16D2A  ; XREF OUT: 0xFFF16D2A:loc_FFF16D2A
  FFF16D0E  FB120C060000      mov.l   #byte_60C, r1  ; XREF OUT: 0x0000060C:byte_60C
  FFF16D14  EF53              mov.l   r5, r3
  FFF16D16  754220            mov.l   #20h, r2 ; ' '
  FFF16D19  7F88              sstr.b
  FFF16D1B  FB122A060000      mov.l   #byte_62A, r1  ; XREF OUT: 0x0000062A:byte_62A
  FFF16D21  5863              movu.b  [r6], r3
  FFF16D23  754220            mov.l   #20h, r2 ; ' '
  FFF16D26  7F88              sstr.b
  FFF16D28  2E2C              bra.b   loc_FFF16D54  ; XREF OUT: 0xFFF16D54:loc_FFF16D54
loc_FFF16D2A:
  ; XREF IN: 0xFFF16D0C(Code_Near_Jump)
  FFF16D2A  FB120C060000      mov.l   #byte_60C, r1  ; XREF OUT: 0x0000060C:byte_60C
  FFF16D30  EF53              mov.l   r5, r3
  FFF16D32  6602              mov.l   #0, r2
  FFF16D34  7F88              sstr.b
  FFF16D36  FB122A060000      mov.l   #byte_62A, r1  ; XREF OUT: 0x0000062A:byte_62A
  FFF16D3C  5863              movu.b  [r6], r3
  FFF16D3E  6602              mov.l   #0, r2
  FFF16D40  7F88              sstr.b
  FFF16D42  FB120C060000      mov.l   #byte_60C, r1  ; XREF OUT: 0x0000060C:byte_60C
  FFF16D48  39F505            bsr.w   sub_FFF1733D  ; XREF OUT: 0xFFF1733D:sub_FFF1733D
  FFF16D4B  FB122A060000      mov.l   #byte_62A, r1  ; XREF OUT: 0x0000062A:byte_62A
  FFF16D51  39EC05            bsr.w   sub_FFF1733D  ; XREF OUT: 0xFFF1733D:sub_FFF1733D
loc_FFF16D54:
  ; XREF IN: 0xFFF16D28(Code_Near_Jump)
  FFF16D54  3C6100            mov.b   #0, 1[r6]
loc_FFF16D57:
  ; XREF IN: 0xFFF16CFC(Code_Near_Jump)
  FFF16D57  3F6601            rtsd    #4, r6-r6
