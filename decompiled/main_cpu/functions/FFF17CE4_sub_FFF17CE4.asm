; ============================================================================
; Function: sub_FFF17CE4
; Address:  0xFFF17CE4 - 0xFFF17D3C (size=88 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF17CB5 (sub_FFF17C50) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9AD4A: '0123456789OA2345678NTA2345678NO12345678NT12345678NE'
; ============================================================================

sub_FFF17CE4:
  ; XREF IN: 0xFFF17CB5(Code_Near_Call)
  FFF17CE4  6E67              pushm   r6-r7
  FFF17CE6  6040              sub     #4, sp
  FFF17CE8  FBF2F8C30000      mov.l   #byte_C3F8, r15  ; XREF OUT: 0x0000C3F8:byte_C3F8
  FFF17CEE  58F5              movu.b  [r15], r5
  FFF17CF0  5DF201            movu.w  2[r15], r2
  FFF17CF3  EF16              mov.l   r1, r6
  FFF17CF5  FB724AADF9FF      mov.l   #unk_FFF9AD4A, r7  ; XREF OUT: 0xFFF9AD4A:unk_FFF9AD4A
  FFF17CFB  63A5              mul     #0Ah, r5
  FFF17CFD  EF01              mov.l   sp, r1
  FFF17CFF  4B57              add     r5, r7
  FFF17D01  05E12C00          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF17D05  FBF2F8C30000      mov.l   #byte_C3F8, r15  ; XREF OUT: 0x0000C3F8:byte_C3F8
  FFF17D0B  5DF501            movu.w  2[r15], r5
  FFF17D0E  EF02              mov.l   sp, r2
  FFF17D10  6643              mov.l   #4, r3
  FFF17D12  7605E803          cmp     #3E8h, r5
  FFF17D16  2804              bge.b   loc_FFF17D1A  ; XREF OUT: 0xFFF17D1A:loc_FFF17D1A
  FFF17D18  6633              mov.l   #3, r3
loc_FFF17D1A:
  ; XREF IN: 0xFFF17D16(Code_Near_Jump), 0xFFF17D35(Code_Near_Jump)
  FFF17D1A  7C03              btst    #0, r3
  FFF17D1C  1E                bne.s   loc_FFF17D22  ; XREF OUT: 0xFFF17D22:loc_FFF17D22
  FFF17D1D  5824              movu.b  [r2], r4
  FFF17D1F  6A44              shar    #4, r4
  FFF17D21  0E                bra.s   loc_FFF17D27  ; XREF OUT: 0xFFF17D27:loc_FFF17D27
loc_FFF17D22:
  ; XREF IN: 0xFFF17D1C(Code_Near_Jump)
  FFF17D22  FD3824            movu.b  [r2+], r4
  FFF17D25  64F4              and     #0Fh, r4
loc_FFF17D27:
  ; XREF IN: 0xFFF17D21(Code_Near_Jump)
  FFF17D27  5B44              movu.b  r4, r4
  FFF17D29  FEC475            movu.b  [r4, r7], r5
  FFF17D2C  6013              sub     #1, r3
  FFF17D2E  5B33              movu.b  r3, r3
  FFF17D30  FD2065            mov.b   r5, [r6+]
  FFF17D33  6103              cmp     #0, r3
  FFF17D35  21E5              bne.b   loc_FFF17D1A  ; XREF OUT: 0xFFF17D1A:loc_FFF17D1A
  FFF17D37  EF61              mov.l   r6, r1
  FFF17D39  3F6703            rtsd    #0Ch, r6-r7
