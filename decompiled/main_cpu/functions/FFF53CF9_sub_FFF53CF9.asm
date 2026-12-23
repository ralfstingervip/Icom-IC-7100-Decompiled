; ============================================================================
; Function: sub_FFF53CF9
; Address:  0xFFF53CF9 - 0xFFF53DA1 (size=168 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1E60E (sub_FFF1E125) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9EF0C: '        '
;   0xFFF9EF15: '                '
; ============================================================================

sub_FFF53CF9:
  ; XREF IN: 0xFFF1E60E(Code_Near_Call)
  FFF53CF9  6E67              pushm   r6-r7
  FFF53CFB  6080              sub     #8, sp
  FFF53CFD  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53D03  5A439305          movu.b  593h[r4], r3
  FFF53D07  6606              mov.l   #0, r6
  FFF53D09  EF35              mov.l   r3, r5
  FFF53D0B  FD748504          div     #4, r5
  FFF53D0F  6345              mul     #4, r5
  FFF53D11  FF0753            sub     r5, r3, r7
  FFF53D14  F647F305          btst    #7, 5F3h[r4].b
  FFF53D18  2156              bne.b   loc_FFF53D6E  ; XREF OUT: 0xFFF53D6E:loc_FFF53D6E
  FFF53D1A  FB52ECEB0000      mov.l   #byte_EBEC, r5  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53D20  5A539305          movu.b  593h[r5], r3
  FFF53D24  FB4244CF0000      mov.l   #byte_CF44, r4  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF53D2A  FEC345            movu.b  [r3, r4], r5
  FFF53D2D  FB22EDEB0000      mov.l   #byte_EBED, r2  ; XREF OUT: 0x0000EBED:byte_EBED
  FFF53D33  6375              mul     #7, r5
  FFF53D35  4B52              add     r5, r2
  FFF53D37  EF01              mov.l   sp, r1
  FFF53D39  05343E00          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF53D3D  EF02              mov.l   sp, r2
  FFF53D3F  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53D45  6683              mov.l   #8, r3
  FFF53D47  05B47802          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF53D4B  6101              cmp     #0, r1
  FFF53D4D  214D              bne.b   loc_FFF53D9A  ; XREF OUT: 0xFFF53D9A:loc_FFF53D9A
  FFF53D4F  5B77              movu.b  r7, r7
  FFF53D51  FB2280F10000      mov.l   #byte_F180, r2  ; XREF OUT: 0x0000F180:byte_F180
  FFF53D57  6C47              shll    #4, r7
  FFF53D59  4B72              add     r7, r2
  FFF53D5B  FB12CEF10000      mov.l   #byte_F1CE, r1  ; XREF OUT: 0x0000F1CE:byte_F1CE
  FFF53D61  754310            mov.l   #10h, r3
  FFF53D64  05977802          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF53D68  6101              cmp     #0, r1
  FFF53D6A  2130              bne.b   loc_FFF53D9A  ; XREF OUT: 0xFFF53D9A:loc_FFF53D9A
  FFF53D6C  2E30              bra.b   loc_FFF53D9C  ; XREF OUT: 0xFFF53D9C:loc_FFF53D9C
loc_FFF53D6E:
  ; XREF IN: 0xFFF53D18(Code_Near_Jump)
  FFF53D6E  FB220CEFF9FF      mov.l   #asc_FFF9EF0C, r2; "        "  ; XREF OUT: 0xFFF9EF0C:asc_FFF9EF0C
  FFF53D74  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53D7A  6683              mov.l   #8, r3
  FFF53D7C  057F7802          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF53D80  6101              cmp     #0, r1
  FFF53D82  2118              bne.b   loc_FFF53D9A  ; XREF OUT: 0xFFF53D9A:loc_FFF53D9A
  FFF53D84  FB2215EFF9FF      mov.l   #asc_FFF9EF15, r2; "                "  ; XREF OUT: 0xFFF9EF15:asc_FFF9EF15
  FFF53D8A  FB12CEF10000      mov.l   #byte_F1CE, r1  ; XREF OUT: 0x0000F1CE:byte_F1CE
  FFF53D90  754310            mov.l   #10h, r3
  FFF53D93  05687802          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF53D97  6101              cmp     #0, r1
  FFF53D99  13                beq.s   loc_FFF53D9C  ; XREF OUT: 0xFFF53D9C:loc_FFF53D9C
loc_FFF53D9A:
  ; XREF IN: 0xFFF53D4D(Code_Near_Jump), 0xFFF53D6A(Code_Near_Jump), 0xFFF53D82(Code_Near_Jump)
  FFF53D9A  6616              mov.l   #1, r6
loc_FFF53D9C:
  ; XREF IN: 0xFFF53D6C(Code_Near_Jump), 0xFFF53D99(Code_Near_Jump)
  FFF53D9C  EF61              mov.l   r6, r1
  FFF53D9E  3F6704            rtsd    #10h, r6-r7
