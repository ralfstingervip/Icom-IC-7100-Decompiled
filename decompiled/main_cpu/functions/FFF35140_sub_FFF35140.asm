; ============================================================================
; Function: sub_FFF35140
; Address:  0xFFF35140 - 0xFFF351B0 (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF351B0 (sub_FFF351B0) [Code_Near_Call]
; ============================================================================

sub_FFF35140:
  ; XREF IN: 0xFFF351B0(Code_Near_Call)
  FFF35140  6605              mov.l   #0, r5
  FFF35142  FBF298B10000      mov.l   #byte_B198, r15  ; XREF OUT: 0x0000B198:byte_B198
  FFF35148  FB129CB10000      mov.l   #byte_B19C, r1  ; XREF OUT: 0x0000B19C:byte_B19C
  FFF3514E  FB22A0B10000      mov.l   #byte_B1A0, r2  ; XREF OUT: 0x0000B1A0:byte_B1A0
  FFF35154  FB32A4B10000      mov.l   #byte_B1A4, r3  ; XREF OUT: 0x0000B1A4:byte_B1A4
  FFF3515A  FB42A8B10000      mov.l   #byte_B1A8, r4  ; XREF OUT: 0x0000B1A8:byte_B1A8
  FFF35160  C7F501            mov.b   r5, 1[r15]
  FFF35163  801D              mov.b   r5, 1[r1]
  FFF35165  802D              mov.b   r5, 1[r2]
  FFF35167  803D              mov.b   r5, 1[r3]
  FFF35169  804D              mov.b   r5, 1[r4]
  FFF3516B  C7F502            mov.b   r5, 2[r15]
  FFF3516E  8095              mov.b   r5, 2[r1]
  FFF35170  80A5              mov.b   r5, 2[r2]
  FFF35172  80B5              mov.b   r5, 2[r3]
  FFF35174  80C5              mov.b   r5, 2[r4]
  FFF35176  FB127DB10000      mov.l   #byte_B17D, r1  ; XREF OUT: 0x0000B17D:byte_B17D
  FFF3517C  66F3              mov.l   #0Fh, r3
  FFF3517E  EF52              mov.l   r5, r2
  FFF35180  7F88              sstr.b
  FFF35182  FB12AFB10000      mov.l   #byte_B1AF, r1  ; XREF OUT: 0x0000B1AF:byte_B1AF
  FFF35188  66F3              mov.l   #0Fh, r3
  FFF3518A  7542FF            mov.l   #-1, r2
  FFF3518D  7F88              sstr.b
  FFF3518F  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF35195  5A45E101          movu.b  1E1h[r4], r5
  FFF35199  6105              cmp     #0, r5
  FFF3519B  2014              beq.b   loc_FFF351AF  ; XREF OUT: 0xFFF351AF:loc_FFF351AF
  FFF3519D  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF351A3  F456              btst    #6, [r5].b
  FFF351A5  1A                bne.s   loc_FFF351AF  ; XREF OUT: 0xFFF351AF:loc_FFF351AF
  FFF351A6  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF351AC  3C4200            mov.b   #0, 2[r4]
loc_FFF351AF:
  ; XREF IN: 0xFFF3519B(Code_Near_Jump), 0xFFF351A5(Code_Near_Jump)
  FFF351AF  02                rts
