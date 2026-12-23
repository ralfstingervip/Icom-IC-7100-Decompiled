; ============================================================================
; Function: sub_FFF4470D
; Address:  0xFFF4470D - 0xFFF44751 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46B03 (sub_FFF46A7B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EDF4: '        '
; ============================================================================

sub_FFF4470D:
  ; XREF IN: 0xFFF46B03(Code_Near_Call)
  FFF4470D  7EA6              push.l  r6
  FFF4470F  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF44715  5845              movu.b  [r4], r5
  FFF44717  6606              mov.l   #0, r6
  FFF44719  6475              and     #7, r5
  FFF4471B  6165              cmp     #6, r5
  FFF4471D  212F              bne.b   loc_FFF4474C  ; XREF OUT: 0xFFF4474C:loc_FFF4474C
  FFF4471F  FB22F4EDF9FF      mov.l   #asc_FFF9EDF4, r2; "        "  ; XREF OUT: 0xFFF9EDF4:asc_FFF9EDF4
  FFF44725  FB12F4E90000      mov.l   #byte_E9F4, r1  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF4472B  6683              mov.l   #8, r3
  FFF4472D  05CE6E03          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF44731  6101              cmp     #0, r1
  FFF44733  2019              beq.b   loc_FFF4474C  ; XREF OUT: 0xFFF4474C:loc_FFF4474C
  FFF44735  FB2210EA0000      mov.l   #byte_EA10, r2  ; XREF OUT: 0x0000EA10:byte_EA10
  FFF4473B  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF44741  6683              mov.l   #8, r3
  FFF44743  05B86E03          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF44747  6101              cmp     #0, r1
  FFF44749  1B                bne.s   loc_FFF4474C  ; XREF OUT: 0xFFF4474C:loc_FFF4474C
  FFF4474A  6616              mov.l   #1, r6
loc_FFF4474C:
  ; XREF IN: 0xFFF4471D(Code_Near_Jump), 0xFFF44733(Code_Near_Jump), 0xFFF44749(Code_Near_Jump)
  FFF4474C  EF61              mov.l   r6, r1
  FFF4474E  3F6601            rtsd    #4, r6-r6
