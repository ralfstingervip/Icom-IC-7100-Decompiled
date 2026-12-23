; ============================================================================
; Function: sub_FFF17430
; Address:  0xFFF17430 - 0xFFF1746F (size=63 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1634B (sub_FFF1632A) [Code_Near_Call]
;   <- 0xFFF163A0 (sub_FFF1632A) [Code_Near_Call]
; ============================================================================

sub_FFF17430:
  ; XREF IN: 0xFFF1634B(Code_Near_Call), 0xFFF163A0(Code_Near_Call)
  FFF17430  5B13              movu.b  r1, r3
  FFF17432  FB1EFFFF00        mov.l   #byte_FFFF, r1  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF17437  755363            cmp     #63h, r3 ; 'c'
  FFF1743A  2A32              bgt.b   loc_FFF1746C  ; XREF OUT: 0xFFF1746C:loc_FFF1746C
  FFF1743C  75535D            cmp     #5Dh, r3 ; ']'
  FFF1743F  2A12              bgt.b   loc_FFF17451  ; XREF OUT: 0xFFF17451:loc_FFF17451
  FFF17441  FB421CE5F7FF      mov.l   #unk_FFF7E51C, r4  ; XREF OUT: 0xFFF7E51C:unk_FFF7E51C
  FFF17447  6C43              shll    #4, r3
  FFF17449  4B34              add     r3, r4
  FFF1744B  B941              movu.w  8[r4], r1
  FFF1744D  4841              add     [r4], r1
  FFF1744F  2E1D              bra.b   loc_FFF1746C  ; XREF OUT: 0xFFF1746C:loc_FFF1746C
loc_FFF17451:
  ; XREF IN: 0xFFF1743F(Code_Near_Jump)
  FFF17451  FB1AA301          mov.l   #1A3h, r1
  FFF17455  75535F            cmp     #5Fh, r3 ; '_'
  FFF17458  2014              beq.b   loc_FFF1746C  ; XREF OUT: 0xFFF1746C:loc_FFF1746C
  FFF1745A  754129            mov.l   #29h, r1 ; ')'
  FFF1745D  75535E            cmp     #5Eh, r3 ; '^'
  FFF17460  200C              beq.b   loc_FFF1746C  ; XREF OUT: 0xFFF1746C:loc_FFF1746C
  FFF17462  754120            mov.l   #20h, r1 ; ' '
  FFF17465  755360            cmp     #60h, r3 ; '`'
  FFF17468  1C                bne.s   loc_FFF1746C  ; XREF OUT: 0xFFF1746C:loc_FFF1746C
  FFF17469  754121            mov.l   #21h, r1 ; '!'
loc_FFF1746C:
  ; XREF IN: 0xFFF1743A(Code_Near_Jump), 0xFFF1744F(Code_Near_Jump), 0xFFF17458(Code_Near_Jump), 0xFFF17460(Code_Near_Jump), 0xFFF17468(Code_Near_Jump)
  FFF1746C  5F11              movu.w  r1, r1
  FFF1746E  02                rts
