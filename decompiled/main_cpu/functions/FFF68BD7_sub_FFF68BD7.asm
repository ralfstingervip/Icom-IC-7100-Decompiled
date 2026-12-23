; ============================================================================
; Function: sub_FFF68BD7
; Address:  0xFFF68BD7 - 0xFFF68C74 (size=157 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF689DC (sub_FFF68976) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF68BB4 (sub_FFF68BB4) [Code_Near_Jump]
; ============================================================================

sub_FFF68BD7:
  ; XREF IN: 0xFFF689DC(Code_Near_Call)
  FFF68BD7  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF68BDD  5845              movu.b  [r4], r5
  FFF68BDF  6145              cmp     #4, r5
  FFF68BE1  16                beq.s   loc_FFF68BE7  ; XREF OUT: 0xFFF68BE7:loc_FFF68BE7
  FFF68BE2  6135              cmp     #3, r5
  FFF68BE4  3B7E00            bne.w   loc_FFF68C62  ; XREF OUT: 0xFFF68C62:loc_FFF68C62
loc_FFF68BE7:
  ; XREF IN: 0xFFF68BE1(Code_Near_Jump)
  FFF68BE7  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF68BED  5845              movu.b  [r4], r5
  FFF68BEF  6105              cmp     #0, r5
  FFF68BF1  2171              bne.b   loc_FFF68C62  ; XREF OUT: 0xFFF68C62:loc_FFF68C62
  FFF68BF3  0536A5FF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF68BF7  6161              cmp     #6, r1
  FFF68BF9  2069              beq.b   loc_FFF68C62  ; XREF OUT: 0xFFF68C62:loc_FFF68C62
  FFF68BFB  FB524A1C0100      mov.l   #byte_11C4A, r5  ; XREF OUT: 0x00011C4A:byte_11C4A
  FFF68C01  F55704            btst    #7, 4[r5].b
  FFF68C04  2023              beq.b   loc_FFF68C27  ; XREF OUT: 0xFFF68C27:loc_FFF68C27
  FFF68C06  F15F04            bclr    #7, 4[r5].b
  FFF68C09  F55504            btst    #5, 4[r5].b
  FFF68C0C  211B              bne.b   loc_FFF68C27  ; XREF OUT: 0xFFF68C27:loc_FFF68C27
  FFF68C0E  F55604            btst    #6, 4[r5].b
  FFF68C11  2116              bne.b   loc_FFF68C27  ; XREF OUT: 0xFFF68C27:loc_FFF68C27
  FFF68C13  F15604            bset    #6, 4[r5].b
  FFF68C16  6643              mov.l   #4, r3
  FFF68C18  FB424A1C0100      mov.l   #byte_11C4A, r4  ; XREF OUT: 0x00011C4A:byte_11C4A
  FFF68C1E  6632              mov.l   #3, r2
loc_FFF68C20:
  ; XREF IN: 0xFFF68C25(Code_Near_Jump)
  FFF68C20  FD2042            mov.b   r2, [r4+]
  FFF68C23  6013              sub     #1, r3
  FFF68C25  21FB              bne.b   loc_FFF68C20  ; XREF OUT: 0xFFF68C20:loc_FFF68C20
loc_FFF68C27:
  ; XREF IN: 0xFFF68C04(Code_Near_Jump), 0xFFF68C0C(Code_Near_Jump), 0xFFF68C11(Code_Near_Jump)
  FFF68C27  F55604            btst    #6, 4[r5].b
  FFF68C2A  2049              beq.b   loc_FFF68C73  ; XREF OUT: 0xFFF68C73:loc_FFF68C73
  FFF68C2C  6641              mov.l   #4, r1
  FFF68C2E  FB224A1C0100      mov.l   #byte_11C4A, r2  ; XREF OUT: 0x00011C4A:byte_11C4A
  FFF68C34  FB32A8170000      mov.l   #byte_17A8, r3  ; XREF OUT: 0x000017A8:byte_17A8
loc_FFF68C3A:
  ; XREF IN: 0xFFF68C59(Code_Near_Jump)
  FFF68C3A  5834              movu.b  [r3], r4
  FFF68C3C  6114              cmp     #1, r4
  FFF68C3E  2011              beq.b   loc_FFF68C4F  ; XREF OUT: 0xFFF68C4F:loc_FFF68C4F
  FFF68C40  6124              cmp     #2, r4
  FFF68C42  200D              beq.b   loc_FFF68C4F  ; XREF OUT: 0xFFF68C4F:loc_FFF68C4F
  FFF68C44  6134              cmp     #3, r4
  FFF68C46  1D                bne.s   loc_FFF68C4B  ; XREF OUT: 0xFFF68C4B:loc_FFF68C4B
  FFF68C47  F82402            mov.b   #2, [r2]
  FFF68C4A  08                bra.s   loc_FFF68C52  ; XREF OUT: 0xFFF68C52:loc_FFF68C52
loc_FFF68C4B:
  ; XREF IN: 0xFFF68C46(Code_Near_Jump)
  FFF68C4B  F82401            mov.b   #1, [r2]
  FFF68C4E  0C                bra.s   loc_FFF68C52  ; XREF OUT: 0xFFF68C52:loc_FFF68C52
loc_FFF68C4F:
  ; XREF IN: 0xFFF68C3E(Code_Near_Jump), 0xFFF68C42(Code_Near_Jump)
  FFF68C4F  F82400            mov.b   #0, [r2]
loc_FFF68C52:
  ; XREF IN: 0xFFF68C4A(Code_Near_Jump), 0xFFF68C4E(Code_Near_Jump)
  FFF68C52  6212              add     #1, r2
  FFF68C54  713318            add     #18h, r3, r3
  FFF68C57  6011              sub     #1, r1
  FFF68C59  21E1              bne.b   loc_FFF68C3A  ; XREF OUT: 0xFFF68C3A:loc_FFF68C3A
  FFF68C5B  F15E04            bclr    #6, 4[r5].b
  FFF68C5E  F15504            bset    #5, 4[r5].b
  FFF68C61  02                rts
loc_FFF68C62:
  ; XREF IN: 0xFFF68BE4(Code_Near_Jump), 0xFFF68BF1(Code_Near_Jump), 0xFFF68BF9(Code_Near_Jump)
  FFF68C62  FB524A1C0100      mov.l   #byte_11C4A, r5  ; XREF OUT: 0x00011C4A:byte_11C4A
  FFF68C68  F55504            btst    #5, 4[r5].b
  FFF68C6B  1D                bne.s   loc_FFF68C70  ; XREF OUT: 0xFFF68C70:loc_FFF68C70
  FFF68C6C  F55604            btst    #6, 4[r5].b
  FFF68C6F  14                beq.s   loc_FFF68C73  ; XREF OUT: 0xFFF68C73:loc_FFF68C73
loc_FFF68C70:
  ; XREF IN: 0xFFF68C6B(Code_Near_Jump)
  FFF68C70  3844FF            bra.w   sub_FFF68BB4  ; XREF OUT: 0xFFF68BB4:sub_FFF68BB4
loc_FFF68C73:
  ; XREF IN: 0xFFF68C2A(Code_Near_Jump), 0xFFF68C6F(Code_Near_Jump)
  FFF68C73  02                rts
