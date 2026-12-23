; ============================================================================
; Function: sub_FFF1DE4F
; Address:  0xFFF1DE4F - 0xFFF1DECF (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC4D (sub_FFF1B9B1) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1DC87 (sub_FFF1DC87) [Code_Near_Call]
;   -> 0xFFF1DD54 (sub_FFF1DD54) [Code_Near_Call]
;   -> 0xFFF1D874 (sub_FFF1D874) [Code_Near_Call]
;   -> 0xFFF1DE03 (sub_FFF1DE03) [Code_Near_Jump]
; ============================================================================

sub_FFF1DE4F:
  ; XREF IN: 0xFFF1BC4D(Code_Near_Call)
  FFF1DE4F  3938FE            bsr.w   sub_FFF1DC87  ; XREF OUT: 0xFFF1DC87:sub_FFF1DC87
  FFF1DE52  3902FF            bsr.w   sub_FFF1DD54  ; XREF OUT: 0xFFF1DD54:sub_FFF1DD54
  FFF1DE55  FB4206AB0000      mov.l   #byte_AB06, r4  ; XREF OUT: 0x0000AB06:byte_AB06
  FFF1DE5B  F84400            mov.b   #0, [r4]
  FFF1DE5E  FB12DEB10000      mov.l   #byte_B1DE, r1  ; XREF OUT: 0x0000B1DE:byte_B1DE
  FFF1DE64  FB2254B5F9FF      mov.l   #unk_FFF9B554, r2  ; XREF OUT: 0xFFF9B554:unk_FFF9B554
  FFF1DE6A  6653              mov.l   #5, r3
  FFF1DE6C  7F8F              smovf
  FFF1DE6E  FB4205AB0000      mov.l   #byte_AB05, r4  ; XREF OUT: 0x0000AB05:byte_AB05
  FFF1DE74  F84400            mov.b   #0, [r4]
  FFF1DE77  FB3211AB0000      mov.l   #byte_AB11, r3  ; XREF OUT: 0x0000AB11:byte_AB11
  FFF1DE7D  FB4259B5F9FF      mov.l   #off_FFF9B559, r4  ; XREF OUT: 0xFFF9B559:off_FFF9B559
  FFF1DE83  E043              mov.l   [r4], [r3]
  FFF1DE85  FB42FCAA0000      mov.l   #byte_AAFC, r4  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1DE8B  5845              movu.b  [r4], r5
  FFF1DE8D  FB320AAB0000      mov.l   #byte_AB0A, r3  ; XREF OUT: 0x0000AB0A:byte_AB0A
  FFF1DE93  75255D            and     #5Dh, r5 ; ']'
  FFF1DE96  7625E300          and     #0E3h, r5
  FFF1DE9A  F834FF            mov.b   #-1, [r3]
  FFF1DE9D  C345              mov.b   r5, [r4]
  FFF1DE9F  FB22BCB50000      mov.l   #byte_B5BC, r2  ; XREF OUT: 0x0000B5BC:byte_B5BC
  FFF1DEA5  FB12E4B10000      mov.l   #byte_B1E4, r1  ; XREF OUT: 0x0000B1E4:byte_B1E4
  FFF1DEAB  6633              mov.l   #3, r3
  FFF1DEAD  7F8F              smovf
  FFF1DEAF  39C5F9            bsr.w   sub_FFF1D874  ; XREF OUT: 0xFFF1D874:sub_FFF1D874
  FFF1DEB2  FB220BAB0000      mov.l   #byte_AB0B, r2  ; XREF OUT: 0x0000AB0B:byte_AB0B
  FFF1DEB8  FB120EAB0000      mov.l   #byte_AB0E, r1  ; XREF OUT: 0x0000AB0E:byte_AB0E
  FFF1DEBE  6633              mov.l   #3, r3
  FFF1DEC0  7F8F              smovf
  FFF1DEC2  FB52ACD50000      mov.l   #byte_D5AC, r5  ; XREF OUT: 0x0000D5AC:byte_D5AC
  FFF1DEC8  F05F              bclr    #7, [r5].b
  FFF1DECA  F05D              bclr    #5, [r5].b
  FFF1DECC  3837FF            bra.w   sub_FFF1DE03  ; XREF OUT: 0xFFF1DE03:sub_FFF1DE03
