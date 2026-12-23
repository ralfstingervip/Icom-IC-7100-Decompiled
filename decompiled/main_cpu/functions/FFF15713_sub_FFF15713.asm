; ============================================================================
; Function: sub_FFF15713
; Address:  0xFFF15713 - 0xFFF15742 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23FE5 (sub_FFF23FCF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF15FF2 (sub_FFF15FF2) [Code_Near_Call]
; ============================================================================

sub_FFF15713:
  ; XREF IN: 0xFFF23FE5(Code_Near_Call)
  FFF15713  6E67              pushm   r6-r7
  FFF15715  FB5250050000      mov.l   #byte_550, r5  ; XREF OUT: 0x00000550:byte_550
  FFF1571B  FB42E0050000      mov.l   #byte_5E0, r4  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15721  595794            movu.b  94h[r5], r7
  FFF15724  ED5624            mov.l   90h[r5], r6
  FFF15727  B14D              movu.b  5[r4], r5
  FFF15729  6175              cmp     #7, r5
  FFF1572B  17                beq.s   loc_FFF15732  ; XREF OUT: 0xFFF15732:loc_FFF15732
  FFF1572C  B145              movu.b  4[r4], r5
  FFF1572E  6015              sub     #1, r5
  FFF15730  8145              mov.b   r5, 4[r4]
loc_FFF15732:
  ; XREF IN: 0xFFF1572B(Code_Near_Jump)
  FFF15732  39C008            bsr.w   sub_FFF15FF2  ; XREF OUT: 0xFFF15FF2:sub_FFF15FF2
  FFF15735  FB42E0050000      mov.l   #byte_5E0, r4  ; XREF OUT: 0x000005E0:byte_5E0
  FFF1573B  8147              mov.b   r7, 4[r4]
  FFF1573D  E346              mov.l   r6, [r4]
  FFF1573F  3F6702            rtsd    #8, r6-r7
