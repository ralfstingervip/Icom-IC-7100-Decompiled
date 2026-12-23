; ============================================================================
; Function: sub_FFF1DFA9
; Address:  0xFFF1DFA9 - 0xFFF1E050 (size=167 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1DEF8 (sub_FFF1DECF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1DF5B (sub_FFF1DF5B) [Code_Near_Call]
;   -> 0xFFF1DF82 (sub_FFF1DF82) [Code_Near_Call]
; ============================================================================

sub_FFF1DFA9:
  ; XREF IN: 0xFFF1DEF8(Code_Near_Call)
  FFF1DFA9  6E69              pushm   r6-r9
  FFF1DFAB  FB3206AB0000      mov.l   #byte_AB06, r3  ; XREF OUT: 0x0000AB06:byte_AB06
  FFF1DFB1  5839              movu.b  [r3], r9
  FFF1DFB3  719501            add     #1, r9, r5
  FFF1DFB6  5B54              movu.b  r5, r4
  FFF1DFB8  61A4              cmp     #0Ah, r4
  FFF1DFBA  2304              bltu.b  loc_FFF1DFBE  ; XREF OUT: 0xFFF1DFBE:loc_FFF1DFBE
  FFF1DFBC  6604              mov.l   #0, r4
loc_FFF1DFBE:
  ; XREF IN: 0xFFF1DFBA(Code_Near_Jump)
  FFF1DFBE  C334              mov.b   r4, [r3]
  FFF1DFC0  EF91              mov.l   r9, r1
  FFF1DFC2  3999FF            bsr.w   sub_FFF1DF5B  ; XREF OUT: 0xFFF1DF5B:sub_FFF1DF5B
  FFF1DFC5  5816              movu.b  [r1], r6
  FFF1DFC7  EF91              mov.l   r9, r1
  FFF1DFC9  39B9FF            bsr.w   sub_FFF1DF82  ; XREF OUT: 0xFFF1DF82:sub_FFF1DF82
  FFF1DFCC  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF1DFD2  5A455001          movu.b  150h[r4], r5
  FFF1DFD6  6608              mov.l   #0, r8
  FFF1DFD8  5817              movu.b  [r1], r7
  FFF1DFDA  6105              cmp     #0, r5
  FFF1DFDC  12                beq.s   loc_FFF1DFE6  ; XREF OUT: 0xFFF1DFE6:loc_FFF1DFE6
  FFF1DFDD  6149              cmp     #4, r9
  FFF1DFDF  14                beq.s   loc_FFF1DFE3  ; XREF OUT: 0xFFF1DFE3:loc_FFF1DFE3
  FFF1DFE0  6159              cmp     #5, r9
  FFF1DFE2  1C                bne.s   loc_FFF1DFE6  ; XREF OUT: 0xFFF1DFE6:loc_FFF1DFE6
loc_FFF1DFE3:
  ; XREF IN: 0xFFF1DFDF(Code_Near_Jump)
  FFF1DFE3  75263F            and     #3Fh, r6 ; '?'
loc_FFF1DFE6:
  ; XREF IN: 0xFFF1DFDC(Code_Near_Jump), 0xFFF1DFE2(Code_Near_Jump)
  FFF1DFE6  4776              cmp     r7, r6
  FFF1DFE8  2063              beq.b   loc_FFF1E04B  ; XREF OUT: 0xFFF1E04B:loc_FFF1E04B
  FFF1DFEA  EF91              mov.l   r9, r1
  FFF1DFEC  3996FF            bsr.w   sub_FFF1DF82  ; XREF OUT: 0xFFF1DF82:sub_FFF1DF82
  FFF1DFEF  C316              mov.b   r6, [r1]
  FFF1DFF1  FB42C6B4F9FF      mov.l   #(aPartialvfoRst+0Eh), r4; ""  ; XREF OUT: 0xFFF9B4C6
  FFF1DFF7  FEC945            movu.b  [r9, r4], r5
  FFF1DFFA  FC3767            xor     r6, r7
  FFF1DFFD  FC3756            xor     r5, r6
  FFF1E000  5376              and     r7, r6
  FFF1E002  5B66              movu.b  r6, r6
  FFF1E004  6106              cmp     #0, r6
  FFF1E006  2045              beq.b   loc_FFF1E04B  ; XREF OUT: 0xFFF1E04B:loc_FFF1E04B
  FFF1E008  6C39              shll    #3, r9
  FFF1E00A  0D                bra.s   loc_FFF1E00F  ; XREF OUT: 0xFFF1E00F:loc_FFF1E00F
loc_FFF1E00B:
  ; XREF IN: 0xFFF1E013(Code_Near_Jump)
  FFF1E00B  6816              shlr    #1, r6
  FFF1E00D  6219              add     #1, r9
loc_FFF1E00F:
  ; XREF IN: 0xFFF1E00A(Code_Near_Jump)
  FFF1E00F  5B66              movu.b  r6, r6
  FFF1E011  7C06              btst    #0, r6
  FFF1E013  20F8              beq.b   loc_FFF1E00B  ; XREF OUT: 0xFFF1E00B:loc_FFF1E00B
  FFF1E015  FB52D0B4F9FF      mov.l   #unk_FFF9B4D0, r5  ; XREF OUT: 0xFFF9B4D0:unk_FFF9B4D0
  FFF1E01B  5B99              movu.b  r9, r9
  FFF1E01D  FEC958            movu.b  [r9, r5], r8
  FFF1E020  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1E026  F452              btst    #2, [r5].b
  FFF1E028  200F              beq.b   loc_FFF1E037  ; XREF OUT: 0xFFF1E037:loc_FFF1E037
  FFF1E02A  755930            cmp     #30h, r9 ; '0'
  FFF1E02D  230A              bltu.b  loc_FFF1E037  ; XREF OUT: 0xFFF1E037:loc_FFF1E037
  FFF1E02F  75581A            cmp     #1Ah, r8
  FFF1E032  15                beq.s   loc_FFF1E037  ; XREF OUT: 0xFFF1E037:loc_FFF1E037
  FFF1E033  75481D            mov.l   #1Dh, r8
  FFF1E036  0D                bra.s   loc_FFF1E03B  ; XREF OUT: 0xFFF1E03B:loc_FFF1E03B
loc_FFF1E037:
  ; XREF IN: 0xFFF1E028(Code_Near_Jump), 0xFFF1E02D(Code_Near_Jump), 0xFFF1E032(Code_Near_Jump)
  FFF1E037  6108              cmp     #0, r8
  FFF1E039  2012              beq.b   loc_FFF1E04B  ; XREF OUT: 0xFFF1E04B:loc_FFF1E04B
loc_FFF1E03B:
  ; XREF IN: 0xFFF1E036(Code_Near_Jump)
  FFF1E03B  FB4207AB0000      mov.l   #byte_AB07, r4  ; XREF OUT: 0x0000AB07:byte_AB07
  FFF1E041  C349              mov.b   r9, [r4]
  FFF1E043  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1E049  C348              mov.b   r8, [r4]
loc_FFF1E04B:
  ; XREF IN: 0xFFF1DFE8(Code_Near_Jump), 0xFFF1E006(Code_Near_Jump), 0xFFF1E039(Code_Near_Jump)
  FFF1E04B  EF81              mov.l   r8, r1
  FFF1E04D  3F6904            rtsd    #10h, r6-r9
