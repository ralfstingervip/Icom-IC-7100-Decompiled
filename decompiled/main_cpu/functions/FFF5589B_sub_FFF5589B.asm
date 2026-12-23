; ============================================================================
; Function: sub_FFF5589B
; Address:  0xFFF5589B - 0xFFF5592B (size=144 bytes, chunks=1)
; Callers (16):
;   <- 0xFFF34924 (sub_FFF34916) [Code_Near_Call]
;   <- 0xFFF34974 (sub_FFF34970) [Code_Near_Call]
;   <- 0xFFF3B2FF (sub_FFF3B2CC) [Code_Near_Call]
;   <- 0xFFF55051 (sub_FFF55051) [Code_Near_Call]
;   <- 0xFFF55069 (sub_FFF55069) [Code_Near_Call]
;   <- 0xFFF55225 (sub_FFF5521C) [Code_Near_Call]
;   <- 0xFFF556BA (sub_FFF556B8) [Code_Near_Call]
;   <- 0xFFF55763 (sub_FFF37B63) [Code_Near_Call]
;   <- 0xFFF557FC (sub_FFF557AE) [Code_Near_Call]
;   <- 0xFFF5585C (sub_FFF5585A) [Code_Near_Call]
;   <- 0xFFF55871 (sub_FFF55871) [Code_Near_Call]
;   <- 0xFFF5592D (sub_FFF5592B) [Code_Near_Call]
;   <- 0xFFF55A1E (sub_FFF55A13) [Code_Near_Call]
;   <- 0xFFF55BF8 (sub_FFF55BF4) [Code_Near_Call]
;   <- 0xFFF55C2B (sub_FFF55C27) [Code_Near_Call]
;   <- 0xFFF55C62 (sub_FFF55C5C) [Code_Near_Call]
; ============================================================================

sub_FFF5589B:
  ; XREF IN: 0xFFF34924(Code_Near_Call), 0xFFF34974(Code_Near_Call), 0xFFF3B2FF(Code_Near_Call), 0xFFF55051(Code_Near_Call), 0xFFF55069(Code_Near_Call), 0xFFF55225(Code_Near_Call), 0xFFF556BA(Code_Near_Call), 0xFFF55763(Code_Near_Call), ... (+8)
  FFF5589B  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF558A1  B959              movu.w  0Ah[r5], r1
  FFF558A3  5F11              movu.w  r1, r1
  FFF558A5  6605              mov.l   #0, r5
  FFF558A7  75517A            cmp     #7Ah, r1 ; 'z'
  FFF558AA  11                beq.s   loc_FFF558B3  ; XREF OUT: 0xFFF558B3:loc_FFF558B3
  FFF558AB  75517F            cmp     #7Fh, r1
  FFF558AE  15                beq.s   loc_FFF558B3  ; XREF OUT: 0xFFF558B3:loc_FFF558B3
  FFF558AF  755181            cmp     #-7Fh, r1
  FFF558B2  1D                bne.s   loc_FFF558B7  ; XREF OUT: 0xFFF558B7:loc_FFF558B7
loc_FFF558B3:
  ; XREF IN: 0xFFF558AA(Code_Near_Jump), 0xFFF558AE(Code_Near_Jump)
  FFF558B3  6615              mov.l   #1, r5
  FFF558B5  2E73              bra.b   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF558B7:
  ; XREF IN: 0xFFF558B2(Code_Near_Jump)
  FFF558B7  755180            cmp     #-80h, r1
  FFF558BA  2031              beq.b   loc_FFF558EB  ; XREF OUT: 0xFFF558EB:loc_FFF558EB
  FFF558BC  755182            cmp     #-7Eh, r1
  FFF558BF  202C              beq.b   loc_FFF558EB  ; XREF OUT: 0xFFF558EB:loc_FFF558EB
  FFF558C1  75517B            cmp     #7Bh, r1 ; '{'
  FFF558C4  202B              beq.b   loc_FFF558EF  ; XREF OUT: 0xFFF558EF:loc_FFF558EF
  FFF558C6  75517C            cmp     #7Ch, r1 ; '|'
  FFF558C9  202A              beq.b   loc_FFF558F3  ; XREF OUT: 0xFFF558F3:loc_FFF558F3
  FFF558CB  75517E            cmp     #7Eh, r1 ; '~'
  FFF558CE  2029              beq.b   loc_FFF558F7  ; XREF OUT: 0xFFF558F7:loc_FFF558F7
  FFF558D0  75517D            cmp     #7Dh, r1 ; '}'
  FFF558D3  2028              beq.b   loc_FFF558FB  ; XREF OUT: 0xFFF558FB:loc_FFF558FB
  FFF558D5  7551B7            cmp     #-49h, r1
  FFF558D8  2027              beq.b   loc_FFF558FF  ; XREF OUT: 0xFFF558FF:loc_FFF558FF
  FFF558DA  7551B8            cmp     #-48h, r1
  FFF558DD  2026              beq.b   loc_FFF55903  ; XREF OUT: 0xFFF55903:loc_FFF55903
  FFF558DF  7551B9            cmp     #-47h, r1
  FFF558E2  2025              beq.b   loc_FFF55907  ; XREF OUT: 0xFFF55907:loc_FFF55907
  FFF558E4  755126            cmp     #26h, r1 ; '&'
  FFF558E7  2024              beq.b   loc_FFF5590B  ; XREF OUT: 0xFFF5590B:loc_FFF5590B
  FFF558E9  2E3F              bra.b   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF558EB:
  ; XREF IN: 0xFFF558BA(Code_Near_Jump), 0xFFF558BF(Code_Near_Jump)
  FFF558EB  6665              mov.l   #6, r5
  FFF558ED  2E3B              bra.b   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF558EF:
  ; XREF IN: 0xFFF558C4(Code_Near_Jump)
  FFF558EF  6625              mov.l   #2, r5
  FFF558F1  2E37              bra.b   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF558F3:
  ; XREF IN: 0xFFF558C9(Code_Near_Jump)
  FFF558F3  6645              mov.l   #4, r5
  FFF558F5  2E33              bra.b   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF558F7:
  ; XREF IN: 0xFFF558CE(Code_Near_Jump)
  FFF558F7  6635              mov.l   #3, r5
  FFF558F9  2E2F              bra.b   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF558FB:
  ; XREF IN: 0xFFF558D3(Code_Near_Jump)
  FFF558FB  6655              mov.l   #5, r5
  FFF558FD  2E2B              bra.b   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF558FF:
  ; XREF IN: 0xFFF558D8(Code_Near_Jump)
  FFF558FF  6675              mov.l   #7, r5
  FFF55901  2E27              bra.b   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF55903:
  ; XREF IN: 0xFFF558DD(Code_Near_Jump)
  FFF55903  66A5              mov.l   #0Ah, r5
  FFF55905  2E23              bra.b   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF55907:
  ; XREF IN: 0xFFF558E2(Code_Near_Jump)
  FFF55907  66B5              mov.l   #0Bh, r5
  FFF55909  2E1F              bra.b   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF5590B:
  ; XREF IN: 0xFFF558E7(Code_Near_Jump)
  FFF5590B  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF55911  5C34              movu.w  [r3], r4
  FFF55913  7554F9            cmp     #-7, r4
  FFF55916  12                beq.s   loc_FFF55920  ; XREF OUT: 0xFFF55920:loc_FFF55920
  FFF55917  7554FC            cmp     #-4, r4
  FFF5591A  11                beq.s   loc_FFF55923  ; XREF OUT: 0xFFF55923:loc_FFF55923
  FFF5591B  7554FF            cmp     #-1, r4
  FFF5591E  10                beq.s   loc_FFF55926  ; XREF OUT: 0xFFF55926:loc_FFF55926
  FFF5591F  09                bra.s   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF55920:
  ; XREF IN: 0xFFF55916(Code_Near_Jump)
  FFF55920  6685              mov.l   #8, r5
  FFF55922  0E                bra.s   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF55923:
  ; XREF IN: 0xFFF5591A(Code_Near_Jump)
  FFF55923  6695              mov.l   #9, r5
  FFF55925  0B                bra.s   loc_FFF55928  ; XREF OUT: 0xFFF55928:loc_FFF55928
loc_FFF55926:
  ; XREF IN: 0xFFF5591E(Code_Near_Jump)
  FFF55926  66C5              mov.l   #0Ch, r5
loc_FFF55928:
  ; XREF IN: 0xFFF558B5(Code_Near_Jump), 0xFFF558E9(Code_Near_Jump), 0xFFF558ED(Code_Near_Jump), 0xFFF558F1(Code_Near_Jump), 0xFFF558F5(Code_Near_Jump), 0xFFF558F9(Code_Near_Jump), 0xFFF558FD(Code_Near_Jump), 0xFFF55901(Code_Near_Jump), ... (+5)
  FFF55928  EF51              mov.l   r5, r1
  FFF5592A  02                rts
