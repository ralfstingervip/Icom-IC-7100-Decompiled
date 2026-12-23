; ============================================================================
; Function: sub_F0FE
; Address:  0x0000F0FE - 0x0000F135 (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F264 (sub_F221) [Code_Near_Call]
; Callees (10):
;   -> 0x0000F0B2 (sub_F0B2) [Code_Near_Call]
;   -> 0x0000EFDE (sub_EFDE) [Code_Near_Call]
;   -> 0x0000F194 (sub_F194) [Code_Near_Call]
;   -> 0x0000F031 (sub_F031) [Code_Near_Call]
;   -> 0x0000F011 (sub_F011) [Code_Near_Call]
;   -> 0x0000E92F (sub_E92F) [Code_Near_Call]
;   -> 0x0000E3CE (sub_E3CE) [Code_Near_Call]
;   -> 0x0000E233 (sub_E233) [Code_Near_Call]
;   -> 0x0000ED68 (sub_ED68) [Code_Near_Call]
;   -> 0x0000E51A (sub_E51A) [Code_Near_Call]
; ============================================================================

sub_F0FE:
  ; XREF IN: 0x0000F264(Code_Near_Call)
  0000F0FE  5066              psh     T2
  0000F100  08FFAF            call    sub_F0B2  ; XREF OUT: 0x0000F0B2:sub_F0B2
  0000F103  2246              mov     T0, T2
  0000F105  6C00EFDE          call    sub_EFDE  ; XREF OUT: 0x0000EFDE:sub_EFDE
  0000F109  6C00F194          call    sub_F194  ; XREF OUT: 0x0000F194:sub_F194
  0000F10D  6C00F031          call    sub_F031  ; XREF OUT: 0x0000F031:sub_F031
  0000F111  6C00F011          call    sub_F011  ; XREF OUT: 0x0000F011:sub_F011
  0000F115  6C00E92F          call    sub_E92F  ; XREF OUT: 0x0000E92F:sub_E92F
  0000F119  6506              bcc     loc_F125, T2 == #0  ; XREF OUT: 0x0000F125:loc_F125
  0000F11B  6C00E3CE          call    sub_E3CE  ; XREF OUT: 0x0000E3CE:sub_E3CE
  0000F11F  6214              bcc     loc_F125, T0 != #0  ; XREF OUT: 0x0000F125:loc_F125
  0000F121  6C00E233          call    sub_E233  ; XREF OUT: 0x0000E233:sub_E233
loc_F125:
  ; XREF IN: 0x0000F119(Code_Near_Jump), 0x0000F11F(Code_Near_Jump)
  0000F125  6C00ED68          call    sub_ED68  ; XREF OUT: 0x0000ED68:sub_ED68
  0000F129  46B2              bclr    INTM
  0000F12B  2264              mov     T2, T0
  0000F12D  6C00E51A          call    sub_E51A  ; XREF OUT: 0x0000E51A:sub_E51A
  0000F131  5062              pop     T2
  0000F133  4804              ret
