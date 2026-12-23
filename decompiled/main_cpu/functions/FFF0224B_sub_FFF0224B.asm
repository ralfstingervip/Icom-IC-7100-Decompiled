; ============================================================================
; Function: sub_FFF0224B
; Address:  0xFFF0224B - 0xFFF022D5 (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF175FA (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF0224B:
  ; XREF IN: 0xFFF175FA(Code_Near_Call)
  FFF0224B  6E25              pushm   r2-r5
  FFF0224D  FB4E30C008        mov.l   #byte_8C030, r4  ; XREF OUT: 0x0008C030:byte_8C030
  FFF02252  5845              movu.b  [r4], r5
  FFF02254  FB2E10C008        mov.l   #byte_8C010, r2  ; XREF OUT: 0x0008C010:byte_8C010
  FFF02259  5823              movu.b  [r2], r3
  FFF0225B  03                nop
  FFF0225C  03                nop
  FFF0225D  03                nop
  FFF0225E  03                nop
  FFF0225F  03                nop
  FFF02260  03                nop
  FFF02261  03                nop
  FFF02262  03                nop
  FFF02263  03                nop
  FFF02264  03                nop
  FFF02265  03                nop
  FFF02266  03                nop
  FFF02267  03                nop
  FFF02268  03                nop
  FFF02269  03                nop
  FFF0226A  03                nop
  FFF0226B  03                nop
  FFF0226C  03                nop
  FFF0226D  03                nop
  FFF0226E  03                nop
  FFF0226F  03                nop
  FFF02270  03                nop
  FFF02271  03                nop
  FFF02272  03                nop
  FFF02273  03                nop
  FFF02274  03                nop
  FFF02275  03                nop
  FFF02276  03                nop
  FFF02277  03                nop
  FFF02278  03                nop
  FFF02279  03                nop
  FFF0227A  03                nop
  FFF0227B  03                nop
  FFF0227C  03                nop
  FFF0227D  03                nop
  FFF0227E  03                nop
  FFF0227F  03                nop
  FFF02280  03                nop
  FFF02281  03                nop
  FFF02282  03                nop
  FFF02283  03                nop
  FFF02284  03                nop
  FFF02285  03                nop
  FFF02286  03                nop
  FFF02287  03                nop
  FFF02288  03                nop
  FFF02289  03                nop
  FFF0228A  03                nop
  FFF0228B  03                nop
  FFF0228C  03                nop
  FFF0228D  03                nop
  FFF0228E  03                nop
  FFF0228F  03                nop
  FFF02290  03                nop
  FFF02291  03                nop
  FFF02292  03                nop
  FFF02293  03                nop
  FFF02294  03                nop
  FFF02295  03                nop
  FFF02296  7865              bset    #6, r5
  FFF02298  C345              mov.b   r5, [r4]
  FFF0229A  03                nop
  FFF0229B  03                nop
  FFF0229C  03                nop
  FFF0229D  03                nop
  FFF0229E  03                nop
  FFF0229F  03                nop
  FFF022A0  03                nop
  FFF022A1  03                nop
  FFF022A2  03                nop
  FFF022A3  03                nop
  FFF022A4  03                nop
  FFF022A5  03                nop
  FFF022A6  03                nop
  FFF022A7  03                nop
  FFF022A8  03                nop
  FFF022A9  03                nop
  FFF022AA  03                nop
  FFF022AB  03                nop
  FFF022AC  03                nop
  FFF022AD  03                nop
  FFF022AE  03                nop
  FFF022AF  03                nop
  FFF022B0  03                nop
  FFF022B1  03                nop
  FFF022B2  03                nop
  FFF022B3  03                nop
  FFF022B4  03                nop
  FFF022B5  03                nop
  FFF022B6  03                nop
  FFF022B7  03                nop
  FFF022B8  03                nop
  FFF022B9  03                nop
  FFF022BA  03                nop
  FFF022BB  03                nop
  FFF022BC  03                nop
  FFF022BD  03                nop
  FFF022BE  03                nop
  FFF022BF  03                nop
  FFF022C0  03                nop
  FFF022C1  03                nop
  FFF022C2  03                nop
  FFF022C3  03                nop
  FFF022C4  03                nop
  FFF022C5  03                nop
  FFF022C6  03                nop
  FFF022C7  03                nop
  FFF022C8  03                nop
  FFF022C9  03                nop
  FFF022CA  03                nop
  FFF022CB  03                nop
  FFF022CC  03                nop
  FFF022CD  03                nop
  FFF022CE  7A65              bclr    #6, r5
  FFF022D0  C345              mov.b   r5, [r4]
  FFF022D2  6F25              popm    r2-r5
  FFF022D4  02                rts
