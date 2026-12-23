; ============================================================================
; Function: sub_FFF32C92
; Address:  0xFFF32C92 - 0xFFF32E08 (size=374 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF45411 (sub_FFF45411) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; Strings referenced (6):
;   0xFFF9EB45: '1.11'
;   0xFFF9EB4A: '       CPU M  '
;   0xFFF9EB59: '           S  '
;   0xFFF9EB68: '           C  '
;   0xFFF9EB77: '       DSP I  '
;   0xFFF9EB86: '           D  '
; ============================================================================

sub_FFF32C92:
  ; XREF IN: 0xFFF819AC(Data_Offset)
  FFF32C92  6E68              pushm   r6-r8
  FFF32C94  6040              sub     #4, sp
  FFF32C96  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF32C9C  B94D              movu.w  0Ah[r4], r5
  FFF32C9E  FB8202B30000      mov.l   #byte_B302, r8  ; XREF OUT: 0x0000B302:byte_B302
  FFF32CA4  7152DB            add     #-25h, r5, r2
  FFF32CA7  EF81              mov.l   r8, r1
  FFF32CA9  5F22              movu.w  r2, r2
  FFF32CAB  390CBA            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF32CAE  F989010101        mov.w   #101h, 2[r8]
  FFF32CB3  F9840400          mov.b   #0, 4[r8]
  FFF32CB7  718605            add     #5, r8, r6
  FFF32CBA  6677              mov.l   #7, r7
loc_FFF32CBC:
  ; XREF IN: 0xFFF32CCB(Code_Near_Jump)
  FFF32CBC  EF61              mov.l   r6, r1
  FFF32CBE  75431A            mov.l   #1Ah, r3
  FFF32CC1  754220            mov.l   #20h, r2 ; ' '
  FFF32CC4  7F88              sstr.b
  FFF32CC6  71661A            add     #1Ah, r6, r6
  FFF32CC9  6017              sub     #1, r7
  FFF32CCB  21F1              bne.b   loc_FFF32CBC  ; XREF OUT: 0xFFF32CBC:loc_FFF32CBC
  FFF32CCD  EF01              mov.l   sp, r1
  FFF32CCF  6643              mov.l   #4, r3
  FFF32CD1  754220            mov.l   #20h, r2 ; ' '
  FFF32CD4  7F88              sstr.b
  FFF32CD6  FB3245EBF9FF      mov.l   #a111, r3; "1.11"  ; XREF OUT: 0xFFF9EB45:a111
  FFF32CDC  E030              mov.l   [r3], 4+var_4[sp]
  FFF32CDE  EF01              mov.l   sp, r1
  FFF32CE0  66F4              mov.l   #0Fh, r4
  FFF32CE2  754330            mov.l   #30h, r3 ; '0'
  FFF32CE5  6642              mov.l   #4, r2
  FFF32CE7  71861F            add     #1Fh, r8, r6
  FFF32CEA  056953FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32CEE  EF61              mov.l   r6, r1
  FFF32CF0  FB224AEBF9FF      mov.l   #aCpuM, r2; "       CPU M  "  ; XREF OUT: 0xFFF9EB4A:aCpuM
  FFF32CF6  66E3              mov.l   #0Eh, r3
  FFF32CF8  7F8F              smovf
  FFF32CFA  62E6              add     #0Eh, r6
  FFF32CFC  E006              mov.l   4+var_4[sp], [r6]
  FFF32CFE  EF01              mov.l   sp, r1
  FFF32D00  6643              mov.l   #4, r3
  FFF32D02  754220            mov.l   #20h, r2 ; ' '
  FFF32D05  7F88              sstr.b
  FFF32D07  FB524BD90000      mov.l   #byte_D94B, r5  ; XREF OUT: 0x0000D94B:byte_D94B
  FFF32D0D  75472E            mov.l   #2Eh, r7 ; '.'
  FFF32D10  C050              mov.b   [r5], 4+var_4[sp]
  FFF32D12  800F              mov.b   r7, 4+var_3[sp]
  FFF32D14  C5500102          mov.b   1[r5], 4+var_2[sp]
  FFF32D18  C5500203          mov.b   2[r5], 4+var_1[sp]
  FFF32D1C  EF01              mov.l   sp, r1
  FFF32D1E  66F4              mov.l   #0Fh, r4
  FFF32D20  754330            mov.l   #30h, r3 ; '0'
  FFF32D23  6642              mov.l   #4, r2
  FFF32D25  718639            add     #39h, r8, r6 ; '9'
  FFF32D28  052B53FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32D2C  EF61              mov.l   r6, r1
  FFF32D2E  FB2259EBF9FF      mov.l   #aS_0, r2; "           S  "  ; XREF OUT: 0xFFF9EB59:aS_0
  FFF32D34  66E3              mov.l   #0Eh, r3
  FFF32D36  7F8F              smovf
  FFF32D38  62E6              add     #0Eh, r6
  FFF32D3A  E006              mov.l   4+var_4[sp], [r6]
  FFF32D3C  EF01              mov.l   sp, r1
  FFF32D3E  6643              mov.l   #4, r3
  FFF32D40  754220            mov.l   #20h, r2 ; ' '
  FFF32D43  7F88              sstr.b
  FFF32D45  FB42D2B10000      mov.l   #byte_B1D2, r4  ; XREF OUT: 0x0000B1D2:byte_B1D2
  FFF32D4B  5845              movu.b  [r4], r5
  FFF32D4D  EF01              mov.l   sp, r1
  FFF32D4F  715530            add     #30h, r5, r5 ; '0'
  FFF32D52  C305              mov.b   r5, 4+var_4[sp]
  FFF32D54  B04D              movu.b  1[r4], r5
  FFF32D56  800F              mov.b   r7, 4+var_3[sp]
  FFF32D58  715530            add     #30h, r5, r5 ; '0'
  FFF32D5B  8085              mov.b   r5, 4+var_2[sp]
  FFF32D5D  B0C5              movu.b  2[r4], r5
  FFF32D5F  66F4              mov.l   #0Fh, r4
  FFF32D61  715530            add     #30h, r5, r5 ; '0'
  FFF32D64  808D              mov.b   r5, 4+var_1[sp]
  FFF32D66  754330            mov.l   #30h, r3 ; '0'
  FFF32D69  6642              mov.l   #4, r2
  FFF32D6B  718653            add     #53h, r8, r6 ; 'S'
  FFF32D6E  05E552FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32D72  EF61              mov.l   r6, r1
  FFF32D74  FB2268EBF9FF      mov.l   #aC_1, r2; "           C  "  ; XREF OUT: 0xFFF9EB68:aC_1
  FFF32D7A  66E3              mov.l   #0Eh, r3
  FFF32D7C  7F8F              smovf
  FFF32D7E  62E6              add     #0Eh, r6
  FFF32D80  E006              mov.l   4+var_4[sp], [r6]
  FFF32D82  EF01              mov.l   sp, r1
  FFF32D84  6643              mov.l   #4, r3
  FFF32D86  754220            mov.l   #20h, r2 ; ' '
  FFF32D89  7F88              sstr.b
  FFF32D8B  FB5270040000      mov.l   #byte_470, r5  ; XREF OUT: 0x00000470:byte_470
  FFF32D91  C15001            mov.b   1[r5], 4+var_4[sp]
  FFF32D94  800F              mov.b   r7, 4+var_3[sp]
  FFF32D96  C5500202          mov.b   2[r5], 4+var_2[sp]
  FFF32D9A  C5500303          mov.b   3[r5], 4+var_1[sp]
  FFF32D9E  EF01              mov.l   sp, r1
  FFF32DA0  66F4              mov.l   #0Fh, r4
  FFF32DA2  754330            mov.l   #30h, r3 ; '0'
  FFF32DA5  6642              mov.l   #4, r2
  FFF32DA7  71866D            add     #6Dh, r8, r6 ; 'm'
  FFF32DAA  05A952FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32DAE  EF61              mov.l   r6, r1
  FFF32DB0  FB2277EBF9FF      mov.l   #aDspI, r2; "       DSP I  "  ; XREF OUT: 0xFFF9EB77:aDspI
  FFF32DB6  66E3              mov.l   #0Eh, r3
  FFF32DB8  7F8F              smovf
  FFF32DBA  62E6              add     #0Eh, r6
  FFF32DBC  E006              mov.l   4+var_4[sp], [r6]
  FFF32DBE  EF01              mov.l   sp, r1
  FFF32DC0  6643              mov.l   #4, r3
  FFF32DC2  754220            mov.l   #20h, r2 ; ' '
  FFF32DC5  7F88              sstr.b
  FFF32DC7  72868700          add     #87h, r8, r6
  FFF32DCB  05462601          bsr.a   sub_FFF45411  ; XREF OUT: 0xFFF45411:sub_FFF45411
  FFF32DCF  EF12              mov.l   r1, r2
  FFF32DD1  EF01              mov.l   sp, r1
  FFF32DD3  6643              mov.l   #4, r3
  FFF32DD5  05FD7EFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF32DD9  C10001            mov.b   4+var_3[sp], 4+var_4[sp]
  FFF32DDC  800F              mov.b   r7, 4+var_3[sp]
  FFF32DDE  EF01              mov.l   sp, r1
  FFF32DE0  66F4              mov.l   #0Fh, r4
  FFF32DE2  754330            mov.l   #30h, r3 ; '0'
  FFF32DE5  6642              mov.l   #4, r2
  FFF32DE7  056C52FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32DEB  EF61              mov.l   r6, r1
  FFF32DED  FB2286EBF9FF      mov.l   #aD_1, r2; "           D  "  ; XREF OUT: 0xFFF9EB86:aD_1
  FFF32DF3  66E3              mov.l   #0Eh, r3
  FFF32DF5  7F8F              smovf
  FFF32DF7  62E6              add     #0Eh, r6
  FFF32DF9  E006              mov.l   4+var_4[sp], [r6]
  FFF32DFB  7282BB00          add     #0BBh, r8, r2
  FFF32DFF  6601              mov.l   #0, r1
  FFF32E01  051E22FF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF32E05  3F6804            rtsd    #10h, r6-r8
